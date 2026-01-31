<?php
include('dbconnect.php');

header('Content-Type: application/json'); // Ensures JSON output

try {
    $dbh = new PDO("mysql:host=" . DB_HOST . ";dbname=" . DB_NAME, DB_USER, DB_PASS);
    $dbh->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);

    $qry = "SELECT * FROM messages";
    $stmt = $dbh->prepare($qry);
    $stmt->execute();

    $clients = $stmt->fetchAll(PDO::FETCH_ASSOC);

    if ($clients) {
        echo json_encode(["status" => 1, "data" => $clients]);
    } else {
        echo json_encode(["status" => 0, "message" => "No records found"]);
    }

} catch (PDOException $e) {
    error_log("Database Error: " . $e->getMessage());
    echo json_encode(["status" => 0, "message" => "Database Error: " . $e->getMessage()]);
}

$dbh = null;
?>
