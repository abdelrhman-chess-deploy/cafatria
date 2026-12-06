<?php
$host = '127.0.0.1';
$dbname = 'cafeteriaa';
$username = 'root';
$password = '01158353178';


$connection = new mysqli($host, $username, $password, $dbname);

if ($connection->connect_error) {
    die("Connection failed: " . $connection->connect_error);
} 
?>
