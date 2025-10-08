<%@ page import="jakarta.servlet.http.*,jakarta.servlet.*" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Login - CleanTrack</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="styles.css" rel="stylesheet">
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-light bg-white shadow-sm">
  <div class="container">
    <a class="navbar-brand" href="index.jsp">CleanTrack</a>
  </div>
</nav>

<div class="form-card">
  <h4 class="mb-3">User Login</h4>
  <form action="LoginServlet" method="post">
    <div class="mb-2"><input name="email" type="email" class="form-control" placeholder="Email" required></div>
    <div class="mb-2"><input name="password" type="password" class="form-control" placeholder="Password" required></div>
    <button class="btn btn-primary w-100" type="submit">Login</button>
  </form>
  <p class="mt-3 text-center"><a href="register.jsp">Create an account</a></p>
</div>
</body>
</html>
