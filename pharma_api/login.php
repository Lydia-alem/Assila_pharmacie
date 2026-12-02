<?php
require 'config.php';
header('Content-Type: application/json');
$data = json_decode(file_get_contents("php://input"), true);

if (empty($data['email']) || empty($data['password'])) {
    jsonResponse(['error' => 'Email and password required'], 400);
}

try {
    $pdo = getConnection();
    $stmt = $pdo->prepare("SELECT * FROM User WHERE email = ?");
    $stmt->execute([$data['email']]);
    $user = $stmt->fetch(PDO::FETCH_ASSOC);

    if (!$user || !password_verify($data['password'], $user['password'])) {
        jsonResponse(['error' => 'Invalid credentials'], 401);
    }

    $token = generateToken($user['id']);
    jsonResponse([
        'message' => 'Login successful',
        'user' => [
            'id' => (int)$user['id'],
            'name' => $user['name'],
            'email' => $user['email'],
            'role' => $user['role']
        ],
        'token' => $token
    ]);
} catch (Exception $e) {
    jsonResponse(['error' => $e->getMessage()], 500);
}