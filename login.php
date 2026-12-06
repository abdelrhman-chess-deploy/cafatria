<?php
session_start();
include('database.php');

if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $username = $_POST['username'];
    $password = $_POST['password'];

    try {

        $stmt = $connection->prepare("SELECT id, username, password, role FROM users WHERE username = ?");
        $stmt->bind_param("s", $username);
        $stmt->execute();
        
        $result = $stmt->get_result();
        $user = $result->fetch_assoc();
        
        if ($user) {
            if (password_verify($password, $user['password'])) {
                $_SESSION['user_id'] = $user['id'];
                $_SESSION['username'] = $user['username'];
                $_SESSION['role'] = $user['role'];

                if ($user['role'] == 'admin') {
                    header("Location: ./admin.php");
                } else {
                    header("Location: ./home.php");


                }
                exit();
            } else {
                $error_message = "Incorrect password!";
            }
        } else {
            $error_message = "Username not found!";
        }
    } catch (PDOException $e) {
        $error_message = "Database connection error: " . $e->getMessage();
    }
}
?>

<!DOCTYPE html>
<html lang="en">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Sign in - Cafeteria</title>
    <link rel="stylesheet" href="assets/site.css">
</head>

<body class="cafe">
    <main class="auth">
        <section class="auth__aside">
            <a class="cafe-brand" href="login.php">Cafeteria <span class="dot">&middot;</span> Campus ordering</a>
            <h1>Order from the campus cafeteria in a few taps.</h1>
            <p>Browse the daily menu, build an order for your room, and follow it from the kitchen to your desk.</p>
            <img src="assets/hero.svg" alt="Illustration of a cup of coffee on a tray">
        </section>

        <section class="auth__panel">
            <div class="auth__card">
                <h2>Welcome back</h2>
                <p class="sub">Sign in to order, or to manage products and orders.</p>

                <?php
                if (isset($error_message)) {
                    echo "<div class='alert-error'>" . htmlspecialchars($error_message) . "</div>";
                }
                ?>

                <form action="" method="POST">
                    <div class="field">
                        <label for="username">Username</label>
                        <input type="text" name="username" id="username" placeholder="e.g. student" autocomplete="username" required>
                    </div>
                    <div class="field">
                        <label for="password">Password</label>
                        <input type="password" name="password" id="password" placeholder="Your password" autocomplete="current-password" required>
                    </div>
                    <button type="submit" class="btn-cafe">Sign in</button>
                </form>

                <div class="auth__meta">
                    <a href="register.php">Create an account</a>
                    <a href="./resetpassword.php">Forgot password?</a>
                </div>

                <div class="demo-box">
                    <h3>Demo accounts</h3>
                    <p>Seeded demo data, free to use. Tap an account to fill the form.</p>
                    <button type="button" class="demo-chip" data-username="admin" data-password="admin123">
                        <span><strong>Administrator</strong> &middot; <code>admin</code></span>
                        <small>admin123</small>
                    </button>
                    <button type="button" class="demo-chip" data-username="student" data-password="student123">
                        <span><strong>Student</strong> &middot; <code>student</code></span>
                        <small>student123</small>
                    </button>
                </div>
            </div>
        </section>
    </main>

    <script>
        document.querySelectorAll('.demo-chip').forEach(function (chip) {
            chip.addEventListener('click', function () {
                document.getElementById('username').value = chip.dataset.username;
                document.getElementById('password').value = chip.dataset.password;
                document.getElementById('password').focus();
            });
        });
    </script>
</body>

</html>
