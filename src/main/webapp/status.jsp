<%@ page import="java.sql.*,com.cleantrack.util.DBConnect" %>
<%
  if (session.getAttribute("userId") == null) {
    response.sendRedirect("login.jsp"); return;
  }
  int userId = (int) session.getAttribute("userId");
  Connection con = com.cleantrack.util.DBConnect.getConnection();
  PreparedStatement ps = con.prepareStatement("SELECT * FROM complaints WHERE user_id=? ORDER BY date_reported DESC");
  ps.setInt(1, userId);
  ResultSet rs = ps.executeQuery();
%>
<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>My Complaints - CleanTrack</title>
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <link href="styles.css" rel="stylesheet">
</head>
<body>
<nav class="navbar navbar-expand-lg navbar-dark bg-success">
  <div class="container">
    <a class="navbar-brand" href="index.jsp">CleanTrack</a>
    <div>
      <a class="btn btn-outline-light btn-sm" href="complaint.jsp">New Complaint</a>
      <a class="btn btn-outline-light btn-sm" href="LogoutServlet">Logout</a>
    </div>
  </div>
</nav>

<div class="container mt-4">
  <div class="table-responsive">
  <table class="table table-striped">
    <thead class="table-dark"><tr><th>ID</th><th>Location</th><th>Description</th><th>Priority</th><th>Status</th><th>Feedback</th></tr></thead>
    <tbody>
      <%
        while(rs.next()){
      %>
      <tr>
        <td><%= rs.getInt("complaint_id") %></td>
        <td><%= rs.getString("location_name") %></td>
        <td><%= rs.getString("description") %></td>
        <td><%= rs.getString("priority") %></td>
        <td>
          <span class="<%= "Pending".equalsIgnoreCase(rs.getString("status"))? "badge badge-pending": ("In Progress".equalsIgnoreCase(rs.getString("status"))? "badge badge-progress":"badge badge-resolved") %>">
            <%= rs.getString("status") %>
          </span>
        </td>
        <td>
          <%
            String st = rs.getString("status");
            String fb = rs.getString("feedback");
            if ("Resolved".equalsIgnoreCase(st) && (fb == null || fb.trim().isEmpty())) {
          %>
            <form action="FeedbackServlet" method="post" class="d-flex">
              <input type="hidden" name="complaint_id" value="<%= rs.getInt("complaint_id") %>">
              <input name="feedback" class="form-control form-control-sm me-2" placeholder="Give feedback">
              <button class="btn btn-sm btn-primary" type="submit">Send</button>
            </form>
          <%
            } else {
              out.print(fb==null? "-" : fb);
            }
          %>
        </td>
      </tr>
      <% } %>
    </tbody>
  </table>
  </div>
</div>
</body>
</html>
