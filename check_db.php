<?php
$db = new mysqli('localhost', 'root', '', 'lokapos_db');
if ($db->connect_error) {
    die("Connection failed: " . $db->connect_error);
}

echo "Updating stores user_id...\n";
$db->query("UPDATE stores SET user_id = 3 WHERE id IN (3, 4)");
echo "Affected rows: " . $db->affected_rows . "\n";

echo "=== STORES ===\n";
$stores = $db->query("SELECT * FROM stores")->fetch_all(MYSQLI_ASSOC);
print_r($stores);
