<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Admin Login - CleanTrack</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="styles.css" rel="stylesheet">
</head>
<body>
<div class="form-card">
  <h4 class="mb-3">Admin Login</h4>
  <form action="AdminLoginServlet" method="post">
    <div class="mb-2"><input name="username" class="form-control" placeholder="Username" required></div>
    <div class="mb-2"><input name="password" type="password" class="form-control" placeholder="Password" required></div>
    <button class="btn btn-primary w-100" type="submit">Login</button>
  </form>
  <p class="mt-3 text-center"><a href="index.jsp">Back to home</a></p>
</div>
</body>
</html>
