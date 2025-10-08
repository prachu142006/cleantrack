<%@ page import="jakarta.servlet.http.*,jakarta.servlet.*" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Register - CleanTrack</title>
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
  <h4 class="mb-3">Create your account</h4>
  <form action="RegisterServlet" method="post">
    <div class="mb-2"><input name="name" class="form-control" placeholder="Full name" required></div>
    <div class="mb-2"><input name="email" type="email" class="form-control" placeholder="Email" required></div>
    <div class="mb-2"><input name="phone" class="form-control" placeholder="Phone"></div>
    <div class="mb-2"><input name="password" type="password" class="form-control" placeholder="Password" required></div>
    <div class="mb-3"><input name="address" class="form-control" placeholder="Address"></div>
    <button class="btn btn-success w-100" type="submit">Register</button>
  </form>
  <p class="mt-3 text-center">Already registered? <a href="login.jsp">Login</a></p>
</div>

</body>
</html>
