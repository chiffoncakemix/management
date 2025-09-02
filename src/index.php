<?php
session_start();
if (!isset($_SESSION['user'])) {
    header('Location: login.php');
    exit;
}
$user = $_SESSION['user'];
?>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Dashboard</title>
</head>
<body>
    <h1>Welcome <?= htmlspecialchars($user['name']) ?></h1>
    <?php if ($user['role'] === 'admin'): ?>
        <p>You have administrative access.</p>
    <?php else: ?>
        <p>You are logged in as a regular user.</p>
    <?php endif; ?>
    <a href="logout.php">Logout</a>
</body>
</html>
