<?php

// ini_set('display_errors', 0);
// ini_set('log_errors', 1);
// error_reporting(E_ALL);

require 'config.php';
// Handle timeouts
register_shutdown_function(function () {
$error = error_get_last();
if ($error && $error['type'] === E_ERROR && str_contains($error['message'], 'Maximum execution time')) {
    http_response_code(504); // Gateway Timeout
    echo json_encode([
        'success' => false,
        'message' => 'Request timed out.'
    ]);
    exit;
}
});
// Handle runtime warnings, notices, etc.
set_error_handler(function ($errno, $errstr, $errfile, $errline) {
    http_response_code(500);
    echo json_encode([
        'success' => false,
        'message' => 'PHP Error',
        'error' => "$errstr in $errfile on line $errline"
    ]);
    exit;
});
// Optional: Handle uncaught exceptions
set_exception_handler(function ($e) {
    http_response_code(500);
    echo json_encode([
        'success' => false,
        'message' => 'Uncaught exception',
        'error' => $e->getMessage()
    ]);
    exit;
});

?>