<%@ page import="java.sql.*, java.util.*" %>
<%@ page import="com.cleantrack.util.DBConnect" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Admin Dashboard - CleanTrack</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Leaflet -->
    <link rel="stylesheet" href="https://unpkg.com/leaflet/dist/leaflet.css" />
    <script src="https://unpkg.com/leaflet/dist/leaflet.js"></script>

    <!-- Chart.js -->
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

    <style>
        body { background: #f4f6f9; font-family: 'Poppins', sans-serif; }
        h1 { background: #0d6efd; color: white; padding: 15px; text-align: center; margin: 0; }
        .container { width: 95%; margin: 25px auto; }
        .card { background: white; border-radius: 12px; padding: 15px; box-shadow: 0 3px 8px rgba(0,0,0,0.1); margin-bottom: 20px; }
        #map { height: 400px; border-radius: 12px; }
        th { background-color: #0d6efd; color: white; }
        .pie-chart-container { width: 280px; height: 280px; margin: 0 auto; }
    </style>
</head>
<body>

<h1>CleanTrack - Admin Dashboard</h1>
<div class="container">

    <!-- Total Points -->
    <div class="card text-center bg-success text-white">
        <h3>Total Points Awarded</h3>
        <%
            int totalPoints = 0;
            try (Connection con = DBConnect.getConnection();
                 Statement st = con.createStatement();
                 ResultSet rs = st.executeQuery("SELECT SUM(points) FROM complaints")) {
                if (rs.next()) totalPoints = rs.getInt(1);
            } catch (Exception e) { e.printStackTrace(); }
        %>
        <h4><%= totalPoints %> Points</h4>
    </div>

    <!-- Complaints Table -->
    <div class="card">
        <h3>Manage Complaints</h3>
        <table class="table table-bordered table-hover">
            <thead>
                <tr>
                    <th>ID</th>
                    <th>User ID</th>
                    <th>Location</th>
                    <th>Description</th>
                    <th>Priority</th>
                    <th>Status</th>
                    <th>Points</th>
                    <th>Action</th>
                </tr>
            </thead>
            <tbody>
                <%
                    List<String[]> markerList = new ArrayList<>();
                    int high=0, med=0, low=0; // Pie chart counters

                    try (Connection con = DBConnect.getConnection();
                         Statement st = con.createStatement();
                         ResultSet rs = st.executeQuery("SELECT * FROM complaints")) {
                        while (rs.next()) {
                            int id = rs.getInt("complaint_id");
                            int uid = rs.getInt("user_id");
                            String loc = rs.getString("location_name");
                            String desc = rs.getString("description");
                            String pri = rs.getString("priority");
                            String status = rs.getString("status");
                            int pts = rs.getInt("points");
                            double lat = rs.getDouble("latitude");
                            double lng = rs.getDouble("longitude");

                            markerList.add(new String[]{loc, desc, pri, String.valueOf(lat), String.valueOf(lng)});

                            // Count for pie chart
                            if("High".equalsIgnoreCase(pri)) high++;
                            else if("Medium".equalsIgnoreCase(pri)) med++;
                            else low++;
                %>
                <tr>
                    <td><%= id %></td>
                    <td><%= uid %></td>
                    <td><%= loc %></td>
                    <td><%= desc %></td>
                    <td><%= pri %></td>
                    <td><%= status %></td>
                    <td><%= pts %></td>
                    <td>
                        <form action="UpdateComplaintServlet" method="post" class="d-flex">
                            <input type="hidden" name="complaint_id" value="<%= id %>">
                            <select name="status" class="form-select form-select-sm me-2">
                                <option <%= status.equals("Pending") ? "selected" : "" %>>Pending</option>
                                <option <%= status.equals("Resolved") ? "selected" : "" %>>Resolved</option>
                            </select>
                            <input type="number" name="points" class="form-control form-control-sm me-2" value="<%= pts %>" min="0" style="width:80px;">
                            <button type="submit" class="btn btn-success btn-sm">Update</button>
                        </form>
                    </td>
                </tr>
                <%      }
                    } catch (Exception e) { e.printStackTrace(); }
                %>
            </tbody>
        </table>
    </div>

    <!-- Map -->
    <div class="card">
        <h3>Complaint Locations</h3>
        <div id="map"></div>
    </div>

    <!-- Pie Chart -->
    <div class="card text-center">
        <h3>Complaints by Priority</h3>
        <div class="pie-chart-container">
            <canvas id="priorityChart"></canvas>
        </div>
    </div>
</div>

<script>
    // Leaflet Map
    const markers = [
        <% for (String[] m : markerList) { %>
        { loc: "<%= m[0] %>", desc: "<%= m[1] %>", pri: "<%= m[2] %>", lat: <%= m[3] %>, lng: <%= m[4] %> },
        <% } %>
    ];

    const map = L.map('map').setView([20.5937, 78.9629], 5);
    L.tileLayer('https://{s}.tile.openstreetmap.org/{z}/{x}/{y}.png', {
        attribution: '&copy; OpenStreetMap contributors'
    }).addTo(map);

    markers.forEach(m => {
        if (!isNaN(m.lat) && !isNaN(m.lng)) {
            const marker = L.marker([m.lat, m.lng]).addTo(map);
            marker.bindPopup(`<b>${m.loc}</b><br>${m.desc}<br><small>Priority: ${m.pri}</small>`);
        }
    });

    // Pie Chart
    const ctx = document.getElementById('priorityChart').getContext('2d');
    const data = {
        labels: ['High','Medium','Low'],
        datasets: [{
            data: [<%= high %>, <%= med %>, <%= low %>],
            backgroundColor: ['#dc3545','#ffc107','#198754'],
            borderColor: '#fff',
            borderWidth: 2
        }]
    };

    new Chart(ctx, {
        type: 'pie',
        data: data,
        options: {
            responsive:true,
            plugins: {
                legend: { position:'bottom', labels:{ boxWidth:15, font:{size:13} } },
                title: { display:false }
            }
        }
    });
</script>

</body>
</html>
