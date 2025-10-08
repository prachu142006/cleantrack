<%@ page import="jakarta.servlet.http.*,jakarta.servlet.*" %>
<%
  if (session.getAttribute("userId") == null) {
      response.sendRedirect("login.jsp");
      return;
  }
  String userName = (String) session.getAttribute("userName");
%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Submit Complaint - CleanTrack</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="styles.css" rel="stylesheet">
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-dark bg-success">
  <div class="container">
    <a class="navbar-brand" href="<%=request.getContextPath()%>/index.jsp">CleanTrack</a>
    <div class="d-flex align-items-center">

      <!-- Notification Container -->
      <div id="notification-container" class="me-3 position-relative">
        <i class="fa fa-bell fa-lg text-white"></i>
        <span id="notification-count">0</span>
        <div id="notification-list"></div>
      </div>

      <span class="text-white me-3">Hi, <%= userName %></span>
      <a class="btn btn-outline-light btn-sm" href="<%=request.getContextPath()%>/LogoutServlet">Logout</a>
    </div>
  </div>
</nav>

<div class="container mt-4">
  <div class="form-card p-4 border rounded shadow-sm bg-light">
    <h4 class="mb-3">File a Complaint</h4>

    <!-- Added enctype for file upload -->
    <form id="complaintForm" action="<%=request.getContextPath()%>/ComplaintServlet" method="post" enctype="multipart/form-data">
      <div class="mb-2">
        <input id="location_name" name="location" class="form-control" placeholder="Location name (e.g., Park Gate)" required>
      </div>

      <!-- Hidden fields for latitude and longitude -->
      <input type="hidden" id="latitude" name="latitude" required>
      <input type="hidden" id="longitude" name="longitude" required>

      <div class="mb-2">
        <textarea name="description" class="form-control" rows="3" placeholder="Describe the problem" required></textarea>
      </div>

      <div class="mb-3">
        <select name="priority" class="form-select">
          <option value="Low">Low</option>
          <option value="Medium" selected>Medium</option>
          <option value="High">High</option>
        </select>
      </div>

      <!-- Photo Upload Field -->
      <div class="mb-3">
        <label for="photo" class="form-label">Upload Photo (optional)</label>
        <input type="file" class="form-control" id="photo" name="photo" accept="image/*">
      </div>

      <button class="btn btn-success w-100" type="submit">Submit Complaint</button>
    </form>

    <p class="mt-3"><a href="<%=request.getContextPath()%>/status.jsp">View My Complaints</a></p>
  </div>
</div>

<script src="https://kit.fontawesome.com/a076d05399.js" crossorigin="anonymous"></script>
<script>
window.addEventListener('DOMContentLoaded', function() {
  const latInput = document.getElementById('latitude');
  const lngInput = document.getElementById('longitude');
  const complaintForm = document.getElementById('complaintForm');

  // Auto-fetch user location
  if (navigator.geolocation) {
    navigator.geolocation.getCurrentPosition(function(position) {
      latInput.value = position.coords.latitude;
      lngInput.value = position.coords.longitude;
    }, function() {
      alert("Unable to fetch location. Please allow location access.");
    });
  } else {
    alert("Geolocation not supported by this browser.");
  }

  // Validate location before submit
  complaintForm.addEventListener('submit', function(e) {
    if (!latInput.value || !lngInput.value) {
      e.preventDefault();
      alert('Location not detected. Please allow location access.');
    }
  });

  // ---------- Notification JS ----------
  const notificationContainer = document.getElementById('notification-container');
  const notificationList = document.getElementById('notification-list');
  const notificationCount = document.getElementById('notification-count');

  function fetchNotifications() {
    fetch('<%=request.getContextPath()%>/fetchNotifications')
      .then(res => res.json())
      .then(data => {
        notificationList.innerHTML = '';
        let unread = 0;

        data.forEach(notif => {
          const div = document.createElement('div');
          div.textContent = notif.message;
          div.className = notif.status === 'unread' ? 'unread' : 'read';
          notificationList.appendChild(div);
          if (notif.status === 'unread') unread++;
        });

        notificationCount.textContent = unread;
      })
      .catch(err => console.log(err));
  }

  // Toggle dropdown
  notificationContainer.addEventListener('click', () => {
    notificationList.style.display = notificationList.style.display === 'block' ? 'none' : 'block';
  });

  // Fetch every 10 seconds
  setInterval(fetchNotifications, 10000);
  fetchNotifications();
});
</script>
</body>
</html>
