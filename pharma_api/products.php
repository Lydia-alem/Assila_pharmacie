<?php
require 'config.php';
$pdo = getConnection();
$method = $_SERVER['REQUEST_METHOD'];

if ($method === 'GET') {
    // Search row limit (security tip from ex 08)
    $limit = 100;
    $stmt = $pdo->prepare("SELECT * FROM Product ORDER BY id DESC LIMIT ?");
    $stmt->bindValue(1, $limit, PDO::PARAM_INT);
    $stmt->execute();
    jsonResponse($stmt->fetchAll(PDO::FETCH_ASSOC));
}

if ($method === 'POST') {
    $data = json_decode(file_get_contents("php://input"), true);
    if (empty($data['name']) || !isset($data['price'])) {
        jsonResponse(['error' => 'Name and price are required'], 400);
    }
    $stmt = $pdo->prepare(
        "INSERT INTO Product (name, description, price, quantity, image_url) VALUES (?,?,?,?,?)"
    );
    $stmt->execute([
        $data['name'],
        $data['description'] ?? '',
        $data['price'],
        $data['quantity'] ?? 0,
        $data['image_url'] ?? null
    ]);
    jsonResponse(['message' => 'Product added', 'id' => (int)$pdo->lastInsertId()], 201);
}