<?php
// dbconnection.php
$host = 'localhost';
$user = 'root';
$password = '';
$database = 'inventory_system';

$conn = new mysqli($host, $user, $password, $database);

if ($conn->connect_error) {
    // Stop execution and show error (you can log instead in production)
    die("Database connection failed: " . $conn->connect_error);
}

// Optionally set charset
$conn->set_charset('utf8mb4');
?>
