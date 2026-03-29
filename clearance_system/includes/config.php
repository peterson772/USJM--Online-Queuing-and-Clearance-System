<?php
// Database configuration
define('DB_HOST', 'localhost');
define('DB_USER', 'clearance_user');
define('DB_PASS', 'clearance123');
define('DB_NAME', 'clearance_db');

// Create connection
$conn = mysqli_connect(DB_HOST, DB_USER, DB_PASS, DB_NAME);

// Check connection
if (!$conn) {
    die("Connection failed: " . mysqli_connect_error());
}

// Set timezone
date_default_timezone_set('Africa/Kampala');

// Start session if not started
if (session_status() == PHP_SESSION_NONE) {
    session_start();
}
?>
