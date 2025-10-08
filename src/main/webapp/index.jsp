<%@ page import="jakarta.servlet.http.*,jakarta.servlet.*" %>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>CleanTrack - Smart Waste Management</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="style.css" rel="stylesheet">
  <style>
    /* Notification styles */
    #notification-container { position: relative; cursor: pointer; margin-left: 15px; }
    #notification-count {
      position: absolute;
      top: -5px;
      right: -5px;
      background: red;
      color: white;
      border-radius: 50%;
      padding: 2px 6px;
      font-size: 0.8rem;
    }
    #notification-list {
      display: none;
      position: absolute;
      top: 30px;
      right: 0;
      background: #fff;
      box-shadow: 0 0 5px gray;
      width: 300px;
      max-height: 300px;
      overflow-y: auto;
      z-index: 1000;
      border-radius: 5px;
    }
    #notification-list .unread { font-weight: bold; padding: 5px 10px; border-bottom: 1px solid #eee; }
    #notification-list .read { padding: 5px 10px; border-bottom: 1px solid #eee; }
  </style>
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-dark bg-success">
  <div class="container">
    <a class="navbar-brand" href="#">CleanTrack</a>
    <div class="d-flex align-items-center">
      <!-- Notification bell -->
      <div id="notification-container">
        <i class="fa fa-bell fa-lg text-light"></i>
        <span id="notification-count">0</span>
        <div id="notification-list"></div>
      </div>
      <!-- User options -->
      <a class="btn btn-outline-light me-2" href="login.jsp">User Login</a>
      <a class="btn btn-light me-2" href="register.jsp">User Register</a>
      <!-- Admin option -->
      <a class="btn btn-warning" href="AdminLogin.jsp">Admin Login</a>
    </div>
  </div>
</nav>

<section class="py-5 text-center">
  <div class="container">
    <h1 class="display-5 fw-bold">CleanTrack — Smart Waste Management</h1>
    <p class="lead text-muted">Report waste issues, track resolution and help keep the city clean.</p>
    <div class="mt-4">
      <!-- User buttons -->
      <a class="btn btn-success btn-lg me-2" href="register.jsp">Get Started</a>
      <a class="btn btn-outline-primary btn-lg me-2" href="login.jsp">Login</a>
      <!-- Admin button -->
      <a class="btn btn-warning btn-lg" href="AdminLogin.jsp">Admin Login</a>
    </div>
  </div>
</section>

<section class="container mb-5">
  <div class="row g-4">
    <div class="col-md-4">
      <div class="stat-card p-3 text-center">
        <i class="fa fa-map-marker fa-2x" style="color:var(--primary)"></i>
        <h5 class="mt-2">Map View</h5>
        <p class="text-muted">See all reported complaints on map</p>
      </div>
    </div>
    <div class="col-md-4">
      <div class="stat-card p-3 text-center">
        <i class="fa fa-bell fa-2x" style="color:#f59e0b"></i>
        <h5 class="mt-2">Notifications</h5>
        <p class="text-muted">Priority alerts for urgent problems</p>
      </div>
    </div>
    <div class="col-md-4">
      <div class="stat-card p-3 text-center">
        <i class="fa fa-chart-pie fa-2x" style="color:#0ea5a3"></i>
        <h5 class="mt-2">Reports</h5>
        <p class="text-muted">Analyze complaint data and trends</p>
      </div>
    </div>
  </div>
</section>

<footer class="footer">© CleanTrack — Smart Waste Management</footer>

<script src="https://kit.fontawesome.com/a076d05399.js" crossorigin="anonymous"></script>
<script>
  // Fetch notifications every 10 seconds
  function fetchNotifications() {
    fetch('fetchNotifications') // Your servlet URL
      .then(res => res.json())
      .then(data => {
        const list = document.getElementById('notification-list');
        const count = document.getElementById('notification-count');
        list.innerHTML = '';
        let unread = 0;

        data.forEach(notif => {
          const div = document.createElement('div');
          div.textContent = notif.message;
          div.className = notif.status === 'unread' ? 'unread' : 'read';
          list.appendChild(div);
          if(notif.status === 'unread') unread++;
        });

        count.textContent = unread;
      })
      .catch(err => console.log(err));
  }

  setInterval(fetchNotifications, 10000); // every 10 seconds
  fetchNotifications(); // initial fetch

  // Toggle notification dropdown
  document.getElementById('notification-container').addEventListener('click', () => {
    const list = document.getElementById('notification-list');
    list.style.display = list.style.display === 'block' ? 'none' : 'block';
  });
</script>
</body>
</html>
