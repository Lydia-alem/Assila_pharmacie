<?php
require 'config.php';
$pdo = getConnection();
$method = $_SERVER['REQUEST_METHOD'];

/* ---------- GET: list current user's orders ---------- */
if ($method === 'GET') {
    $userId = $_GET['user_id'] ?? null;
    if (!$userId) jsonResponse(['error' => 'Missing user_id'], 400);

    $stmt = $pdo->prepare(
        "SELECT id, user_id, total_price, created_at, status
         FROM `Order` WHERE user_id = ? ORDER BY id DESC LIMIT 100"
    );
    $stmt->execute([$userId]);
    jsonResponse($stmt->fetchAll(PDO::FETCH_ASSOC));
}

/* ---------- POST: create order ---------- */
if ($method === 'POST') {
    $data = json_decode(file_get_contents("php://input"), true);

    if (empty($data['user_id']) || empty($data['items']) || !is_array($data['items'])) {
        jsonResponse(['error' => 'user_id and items are required'], 400);
    }

    $userId = (int)$data['user_id'];
    $items = $data['items'];

    try {
        $pdo->beginTransaction();

        // 1. Recompute total server-side (never trust client totals)
        $total = 0.0;
        $validatedItems = [];

        $prodStmt = $pdo->prepare("SELECT id, price, quantity FROM Product WHERE id = ? FOR UPDATE");

        foreach ($items as $item) {
            $pid  = (int)($item['product_id'] ?? 0);
            $qty  = (int)($item['quantity'] ?? 0);
            if ($pid <= 0 || $qty <= 0) {
                $pdo->rollBack();
                jsonResponse(['error' => 'Invalid item in cart'], 400);
            }
            $prodStmt->execute([$pid]);
            $p = $prodStmt->fetch(PDO::FETCH_ASSOC);
            if (!$p) {
                $pdo->rollBack();
                jsonResponse(['error' => "Product $pid not found"], 404);
            }
            if ((int)$p['quantity'] < $qty) {
                $pdo->rollBack();
                jsonResponse(['error' => "Not enough stock for product $pid"], 409);
            }
            $unitPrice = (float)$p['price'];
            $total += $unitPrice * $qty;
            $validatedItems[] = [
                'product_id' => $pid,
                'quantity'   => $qty,
                'unit_price' => $unitPrice,
            ];
        }

        // 2. Insert order
        $orderStmt = $pdo->prepare(
            "INSERT INTO `Order` (user_id, total_price, status) VALUES (?, ?, 'pending')"
        );
        $orderStmt->execute([$userId, $total]);
        $orderId = (int)$pdo->lastInsertId();

        // 3. Insert items + decrement stock
        $itemStmt = $pdo->prepare(
            "INSERT INTO `OrderItem` (order_id, product_id, quantity, unit_price)
             VALUES (?, ?, ?, ?)"
        );
        $stockStmt = $pdo->prepare(
            "UPDATE Product SET quantity = quantity - ? WHERE id = ?"
        );
        foreach ($validatedItems as $v) {
            $itemStmt->execute([$orderId, $v['product_id'], $v['quantity'], $v['unit_price']]);
            $stockStmt->execute([$v['quantity'], $v['product_id']]);
        }

        $pdo->commit();
        jsonResponse([
            'message' => 'Order placed',
            'id' => $orderId,
            'total_price' => $total,
        ], 201);
    } catch (Exception $e) {
        if ($pdo->inTransaction()) $pdo->rollBack();
        jsonResponse(['error' => $e->getMessage()], 500);
    }
}

jsonResponse(['error' => 'Method not allowed'], 405);