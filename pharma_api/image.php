<?php
require 'config.php';

header("Access-Control-Allow-Origin: *");
header("Access-Control-Allow-Methods: GET, OPTIONS");
header("Access-Control-Allow-Headers: Content-Type");

if ($_SERVER['REQUEST_METHOD'] === 'OPTIONS') {
    http_response_code(204);
    exit;
}

$file = $_GET['file'] ?? '';
// Normalize slashes and remove leading uploads/ or slashes if needed
$file = ltrim($file, '/');
if (str_starts_with($file, 'uploads/')) {
    $file = substr($file, strlen('uploads/'));
}
$file = basename($file);

$path = __DIR__ . DIRECTORY_SEPARATOR . 'uploads' . DIRECTORY_SEPARATOR . $file;

if (!empty($file) && file_exists($path)) {
    $mime = mime_content_type($path);
    header("Content-Type: " . ($mime ?: 'image/png'));
    header("Content-Length: " . filesize($path));
    readfile($path);
    exit;
}

http_response_code(404);
echo json_encode(['error' => 'Image not found']);
