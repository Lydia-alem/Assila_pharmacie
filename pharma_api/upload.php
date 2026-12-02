<?php
require 'config.php';

if ($_SERVER['REQUEST_METHOD'] !== 'POST') {
    jsonResponse(['error' => 'Only POST is allowed'], 405);
}

if (!isset($_FILES['image'])) {
    jsonResponse(['error' => 'An image file is required'], 400);
}

$file = $_FILES['image'];
if ($file['error'] !== UPLOAD_ERR_OK) {
    jsonResponse(['error' => 'The image upload failed'], 400);
}

if ($file['size'] > 5 * 1024 * 1024) {
    jsonResponse(['error' => 'Image must be 5 MB or smaller'], 413);
}

$mimeType = (new finfo(FILEINFO_MIME_TYPE))->file($file['tmp_name']);
$allowedTypes = [
    'image/jpeg' => 'jpg',
    'image/png' => 'png',
    'image/webp' => 'webp',
];
if (!isset($allowedTypes[$mimeType])) {
    jsonResponse(['error' => 'Choose a JPEG, PNG, or WebP image'], 415);
}

$uploadDirectory = __DIR__ . DIRECTORY_SEPARATOR . 'uploads';
if (!is_dir($uploadDirectory) && !mkdir($uploadDirectory, 0755, true)) {
    jsonResponse(['error' => 'Could not create the image storage folder'], 500);
}
if (!is_writable($uploadDirectory)) {
    jsonResponse(['error' => 'The image storage folder is not writable'], 500);
}

$filename = bin2hex(random_bytes(16)) . '.' . $allowedTypes[$mimeType];
if (!move_uploaded_file(
    $file['tmp_name'],
    $uploadDirectory . DIRECTORY_SEPARATOR . $filename
)) {
    jsonResponse(['error' => 'Could not save the uploaded image'], 500);
}

jsonResponse(['image_url' => 'uploads/' . $filename], 201);
