<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1" />
  <title>Admin Login</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet" />
  <style>
    body {
      margin: 0;
      padding: 0;
      height: 100vh;
      display: flex;
      justify-content: center;
      align-items: center;
      background-color: #ffffff; /* Clean light gray background */
      flex-direction: column;
    }

    .brand-header {
      display: flex;
      align-items: center;
      justify-content: center;
      margin-bottom: 20px;
    }

    .brand-header img {
      height: 40px;
      margin-right: 10px;
    }

    .brand-header span {
      font-size: 1.8rem;
      font-weight: bold;
      color: #003366;
    }

    .login-box {
      background-color: white;
      padding: 30px;
      border-radius: 12px;
      width: 100%;
      max-width: 350px;
      box-shadow: 0 0 15px rgba(0,0,0,0.1);
    }

    .form-text a {
      cursor: pointer;
    }
  </style>
</head>
<body>

  <!-- Brand with Logo -->
  <div class="brand-header">
    <img src="images/logo.png" alt="Logo" style="height: 40px; vertical-align: middle; margin-right: 10px;">

    <span>ORIENTAL PHOTOGRAPHIX</span>
  </div>

  <!-- Login Form -->
  <div class="login-box">
    <h4 class="text-center mb-4">Admin Login</h4>
    <form onsubmit="return checkLogin(event)">
      <div class="mb-3">
        <label class="form-label" for="username">Username</label>
        <input type="text" id="username" class="form-control" placeholder="Enter username" required />
      </div>
      <div class="mb-3">
        <label class="form-label" for="password">Password</label>
        <input type="password" id="password" class="form-control" placeholder="Enter password" required />
        <div class="form-text text-end">
          <a onclick="togglePassword()">Show</a>
        </div>
      </div>
      <div class="d-grid">
        <button type="submit" class="btn btn-primary">Login</button>
      </div>
    </form>
  </div>

  <script>
    function togglePassword() {
      const pass = document.getElementById("password");
      pass.type = pass.type === "password" ? "text" : "password";
    }

    function checkLogin(event) {
      event.preventDefault();

      const username = document.getElementById("username").value;
      const password = document.getElementById("password").value;

      if (username === "admin" && password === "123456") {
        alert("✅ Login successful! Welcome, admin.");
        window.location.href = "admin.php";
      } else {
        alert("❌ Invalid username or password.");
      }

      return false;
    }
  </script>

</body>
</html>
