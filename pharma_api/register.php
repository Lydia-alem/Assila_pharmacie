<?php
require 'config.php';
header('Content-Type: application/json');
$data = json_decode(file_get_contents("php://input"), true);

if (empty($data['name']) || empty($data['email']) || empty($data['password'])) {
    jsonResponse(['error' => 'All fields are required'], 400);
}

try {
    $pdo = getConnection();
    // Prepared statement (ex 08 bonus)
    $check = $pdo->prepare("SELECT id FROM User WHERE email = ?");
    $check->execute([$data['email']]);
    if ($check->fetch()) jsonResponse(['error' => 'Email already used'], 409);

    $hash = password_hash($data['password'], PASSWORD_DEFAULT);
    $stmt = $pdo->prepare(
        "INSERT INTO User (name, email, password, role) VALUES (?, ?, ?, ?)"
    );
    $stmt->execute([
        $data['name'],
        $data['email'],
        $hash,
        $data['role'] ?? 'client'
    ]);

    $id = $pdo->lastInsertId();
    $token = generateToken($id);
    jsonResponse([
        'message' => 'Registration successful',
        'user' => ['id' => (int)$id, 'name' => $data['name'],
                   'email' => $data['email'], 'role' => $data['role'] ?? 'client'],
        'token' => $token
    ], 201);
} catch (Exception $e) {
    jsonResponse(['error' => $e->getMessage()], 500);
}