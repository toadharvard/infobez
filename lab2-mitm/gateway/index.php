<!DOCTYPE html>
<html>
<head>
    <title>Instagram Login</title>
</head>
<body>
    <h2>Login to Instagram</h2>
    <!-- Уязвимость XSS: вывод параметра name без фильтрации -->
    <?php
    if (isset($_GET['name'])) {
        echo "<h3>Welcome, " . $_GET['name'] . "!</h3>";
    }
    ?>
    <form action="login.php" method="POST">
        <label>Username:</label><br>
        <input type="text" name="username"><br>
        <label>Password:</label><br>
        <input type="password" name="password"><br><br>
        <input type="submit" value="Login">
    </form>
</body>
</html>
