<?php
require 'config.php';
$pdo = getConnection();
$method = $_SERVER['REQUEST_METHOD'];

if ($method === 'GET') {
    $id = $_GET['id'] ?? null;
    if (!$id) jsonResponse(['error' => 'Missing user id'], 400);
    $stmt = $pdo->prepare(
        "SELECT id, name, email, role, avatar_url, address, latitude, longitude
         FROM User WHERE id = ?"
    );
    $stmt->execute([$id]);
    $u = $stmt->fetch(PDO::FETCH_ASSOC);
    if (!$u) jsonResponse(['error' => 'Not found'], 404);
    jsonResponse($u);
}

if ($method === 'PUT') {
    $data = json_decode(file_get_contents("php://input"), true);
    $id = $_GET['id'] ?? null;
    if (!$id) jsonResponse(['error' => 'Missing user id'], 400);

    // Update basic info
    if (isset($data['name']) || isset($data['address']) ||
        isset($data['latitude']) || isset($data['longitude']) ||
        isset($data['avatar_url'])) {
        $fields = [];
        $values = [];
        foreach (['name','address','latitude','longitude','avatar_url'] as $f) {
            if (array_key_exists($f, $data)) {
                $fields[] = "$f = ?";
                $values[] = $data[$f];
            }
        }
        if (!empty($fields)) {
            $values[] = $id;
            $stmt = $pdo->prepare(
                "UPDATE User SET " . implode(', ', $fields) . " WHERE id = ?"
            );
            $stmt->execute($values);
        }
    }

    // Password change (only if provided)
    if (!empty($data['password'])) {
        if (strlen($data['password']) < 4) {
            jsonResponse(['error' => 'Password too short'], 400);
        }
        $hash = password_hash($data['password'], PASSWORD_DEFAULT);
        $stmt = $pdo->prepare("UPDATE User SET password = ? WHERE id = ?");
        $stmt->execute([$hash, $id]);
    }

    jsonResponse(['message' => 'Profile updated']);
}

jsonResponse(['error' => 'Method not allowed'], 405);