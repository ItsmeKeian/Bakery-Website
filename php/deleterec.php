<?php
include('dbconnect.php');

if (isset($_POST['orderid'])) {
    $orderid = $_POST['orderid'];

    try {
        $dbh = new PDO("mysql:host=" . DB_HOST . ";dbname=" . DB_NAME, DB_USER, DB_PASS);
        $dbh->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);

        $stmt = $dbh->prepare("DELETE FROM orders WHERE orderid = :orderid");
        $stmt->bindParam(':orderid', $orderid, PDO::PARAM_INT); // ✅ Fixed typo here
        $stmt->execute();

        echo "success";
    } catch (PDOException $e) {
        echo "error: " . $e->getMessage();
    }
} else {
    echo "error: order ID not set.";
}
?>
