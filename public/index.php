<?php
header('Content-Type: application/json');
$uri = parse_url($_SERVER['REQUEST_URI'], PHP_URL_PATH);
if ($uri === '/health') { echo json_encode(['status' => 'ok', 'framework' => 'laravel']); }
else { echo json_encode(['message' => 'Laravel Works!']); }