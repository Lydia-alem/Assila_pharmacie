<?php
require 'config.php';
$pdo = getConnection();
$method = $_SERVER['REQUEST_METHOD'];
$id = $_GET['id'] ?? null;

if (!$id) jsonResponse(['error' => 'Missing product id'], 400);

if ($method === 'GET') {
    $stmt = $pdo->prepare("SELECT * FROM Product WHERE id = ?");
    $stmt->execute([$id]);
    $p = $stmt->fetch(PDO::FETCH_ASSOC);
    $p ? jsonResponse($p) : jsonResponse(['error' => 'Not found'], 404);
}

if ($method === 'PUT') {
    $data = json_decode(file_get_contents("php://input"), true);
    $stmt = $pdo->prepare(
        "UPDATE Product SET name=?, description=?, price=?, quantity=?, image_url=? WHERE id=?"
    );
    $stmt->execute([
        $data['name'],
        $data['description'],
        $data['price'],
        $data['quantity'],
        $data['image_url'] ?? null,
        $id
    ]);
    jsonResponse(['message' => 'Product updated']);
}

if ($method === 'DELETE') {
    $stmt = $pdo->prepare("DELETE FROM Product WHERE id = ?");
    $stmt->execute([$id]);
    jsonResponse(['message' => 'Product deleted']);
}