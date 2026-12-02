<?php
require 'config.php';
$pdo = getConnection();
$id = $_GET['id'] ?? null;
if (!$id) jsonResponse(['error' => 'Missing order id'], 400);

if ($_SERVER['REQUEST_METHOD'] !== 'GET') {
    jsonResponse(['error' => 'Method not allowed'], 405);
}

$stmt = $pdo->prepare(
    "SELECT id, user_id, total_price, created_at, status FROM `Order` WHERE id = ?"
);
$stmt->execute([$id]);
$order = $stmt->fetch(PDO::FETCH_ASSOC);
if (!$order) jsonResponse(['error' => 'Order not found'], 404);

$itemStmt = $pdo->prepare(
    "SELECT oi.product_id, oi.quantity, oi.unit_price, p.name, p.image_url
     FROM `OrderItem` oi
     JOIN Product p ON p.id = oi.product_id
     WHERE oi.order_id = ?"
);
$itemStmt->execute([$id]);
$order['items'] = $itemStmt->fetchAll(PDO::FETCH_ASSOC);

jsonResponse($order);