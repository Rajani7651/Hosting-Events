<%@ page import="java.sql.*" %>
<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>BookMyShow | Discover Events</title>
    <style>
        :root {
            --bg: #0f172a;
            --card-bg: #1e293b;
            --accent: #dc2626;
            --text: #f8fafc;
            --text-muted: #94a3b8;
        }
        body {
            font-family: 'Segoe UI', system-ui, sans-serif;
            background-color: var(--bg);
            color: var(--text);
            margin: 0;
            padding: 0;
        }
        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 3rem 1.5rem;
        }
        .header-section {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 2.5rem;
            border-bottom: 1px solid #1e293b;
            padding-bottom: 1.5rem;
        }
        h1 { margin: 0; font-size: 2.2rem; font-weight: 800; }
        
        .dropdown select {
            padding: 10px 20px;
            font-size: 1rem;
            background-color: var(--card-bg);
            color: white;
            border: 1px solid #334155;
            border-radius: 8px;
            cursor: pointer;
            outline: none;
        }

        .event-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(320px, 1fr));
            gap: 2rem;
        }
        .event-card {
            background-color: var(--card-bg);
            border-radius: 14px;
            overflow: hidden;
            box-shadow: 0 10px 20px rgba(0,0,0,0.2);
            border: 1px solid #233147;
            transition: transform 0.3s ease, border-color 0.3s;
        }
        .event-card:hover {
            transform: translateY(-5px);
            border-color: var(--accent);
        }
        .event-card img {
            width: 100%;
            height: 220px;
            object-fit: cover;
            background: #334155;
        }
        .event-details { padding: 1.5rem; }
        .event-details h2 { margin: 0 0 0.5rem 0; font-size: 1.4rem; color: white; }
        .event-details p { color: var(--text-muted); font-size: 0.95rem; line-height: 1.5; margin: 0; }
    </style>
</head>
<body>

<div class="container">
    <div class="header-section">
        <h1>Explore Recommended Events</h1>
        <div class="dropdown">
            <form method="GET" action="recommendation.jsp">
                <select name="location" id="location" onchange="this.form.submit()">
                    <option value="">🗺️ Filter by Location</option>
                    <%
                        Connection conn = null;
                        Statement stmt = null;
                        try {
                            Class.forName("com.mysql.cj.jdbc.Driver");
                            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/events_db", "root", "123456");
                            String sql = "SELECT DISTINCT location FROM events";
                            stmt = conn.createStatement();
                            ResultSet rs = stmt.executeQuery(sql);
                            while (rs.next()) {
                                String location = rs.getString("location");
                    %>
                                <option value="<%= location %>"><%= location %></option>
                    <%
                            }
                            rs.close(); stmt.close(); conn.close();
                        } catch (Exception e) { e.printStackTrace(); }
                    %>
                </select>
            </form>
        </div>
    </div>

    <div class="event-grid">
        <%
            String selectedLocation = request.getParameter("location");
            if (selectedLocation != null && !selectedLocation.isEmpty()) {
                try {
                    conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/show", "root", "123456");
                    String sql = "SELECT * FROM events WHERE location = ?";
                    PreparedStatement ps = conn.prepareStatement(sql);
                    ps.setString(1, selectedLocation);
                    ResultSet rs = ps.executeQuery();

                    while (rs.next()) {
                        String eventName = rs.getString("event_name");
                        String description = rs.getString("description");
                        Blob imageBlob = rs.getBlob("image");
                        String base64Image = null;

                        if (imageBlob != null) {
                            byte[] imageBytes = imageBlob.getBytes(1, (int) imageBlob.length());
                            base64Image = java.util.Base64.getEncoder().encodeToString(imageBytes);
                        }
        %>
                        <div class="event-card">
                            <img src="data:image/jpeg;base64,<%= base64Image != null ? base64Image : "" %>" alt="Event Poster">
                            <div class="event-details">
                                <h2><%= eventName %></h2>
                                <p><%= description.length() > 90 ? description.substring(0, 90) + "..." : description %></p>
                            </div>
                        </div>
        <%
                    }
                    rs.close(); ps.close(); conn.close();
                } catch (Exception e) { e.printStackTrace(); }
            }
        %>
    </div>
</div>

</body>
</html>