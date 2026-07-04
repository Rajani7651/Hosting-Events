<%@ page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>BookMyShow | Events Index</title>
    <style>
        :root {
            --bg: #0f172a;
            --card-bg: #1e293b;
            --accent: #dc2626;
            --accent-hover: #b91c1c;
            --text: #f8fafc;
            --text-muted: #94a3b8;
        }

        body {
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', system-ui, sans-serif;
            background-color: var(--bg);
            color: var(--text);
        }

        /* Navigation bar */
        .navbar {
            background-color: var(--card-bg);
            padding: 1.2rem 2rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 1px solid #334155;
        }

        .navbar .logo {
            font-size: 1.5rem;
            font-weight: 800;
            color: var(--text);
            letter-spacing: 0.5px;
        }

        .navbar .logo span {
            color: var(--accent);
        }

        .navbar a {
            color: var(--text-muted);
            text-decoration: none;
            font-size: 1rem;
            margin: 0 15px;
            font-weight: 500;
            transition: color 0.2s;
        }

        .navbar a:hover {
            color: var(--text);
        }

        /* Header Banner */
        .header {
            text-align: center;
            padding: 4.5rem 1.5rem;
            background: linear-gradient(180deg, #1e293b 0%, #0f172a 100%);
            border-bottom: 1px solid #1e293b;
        }

        .header h1 {
            margin: 0;
            font-size: 3.5rem;
            font-weight: 900;
            color: var(--text);
            letter-spacing: -1px;
        }

        /* Layout Structure */
        .event-section {
            max-width: 1200px;
            margin: 3rem auto;
            padding: 0 1.5rem;
        }

        .section-header {
            display: flex;
            justify-content: space-between;
            align-items: flex-end;
            border-bottom: 2px solid #1e293b;
            padding-bottom: 0.75rem;
            margin-bottom: 1.5rem;
        }

        .event-section h2 {
            margin: 0;
            color: var(--text);
            font-size: 1.75rem;
            font-weight: 700;
        }

        /* Minimalistic Inline View All Links */
        .view-all-link {
            color: var(--accent);
            text-decoration: none;
            font-size: 0.95rem;
            font-weight: 600;
            transition: color 0.2s;
        }

        .view-all-link:hover {
            color: #f87171;
        }

        /* Responsive Event Grid */
        .event-container {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(320px, 1fr));
            gap: 2rem;
            margin-bottom: 1rem;
        }

        .event-card {
            background-color: var(--card-bg);
            border-radius: 12px;
            overflow: hidden;
            border: 1px solid #233147;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.2);
            transition: transform 0.3s ease, border-color 0.3s;
            display: flex;
            flex-direction: column;
        }

        .event-card:hover {
            transform: translateY(-5px);
            border-color: var(--accent);
        }

        .event-card img {
            width: 100%;
            height: 200px;
            object-fit: cover;
            background-color: #334155;
        }

        .card-content {
            padding: 1.25rem;
            display: flex;
            flex-direction: column;
            flex-grow: 1;
        }

        .event-card h3 {
            color: var(--text);
            margin: 0 0 0.5rem 0;
            font-size: 1.3rem;
            font-weight: 600;
        }

        .event-card p {
            margin: 0;
            font-size: 0.95rem;
            color: var(--text-muted);
            line-height: 1.5;
        }
    </style>
</head>
<body>

    <div class="navbar">
        <div class="logo">NEXT<span>FEST</span></div>
        <div class="nav-links">
            <a href="index.jsp">Home</a>
            <a href="offers.jsp">Special Offers</a>
            <a href="recommendation.jsp">Recommendations</a>
        </div>
    </div>

    <div class="header">
        <h1>Next Fest</h1>
    </div>

    <%
        Connection conn = null;
        Statement stmt = null;
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/events_db", "root", "123456");
    %>

    <div class="event-section">
        <div class="section-header">
            <h2>Party Events</h2>
            <a class="view-all-link" href="display_events.jsp?category_id=1">View All Events →</a>
        </div>
        <div class="event-container">
            <%
                String sql1 = "SELECT * FROM events WHERE category_id = 1 LIMIT 3";
                stmt = conn.createStatement();
                ResultSet rs1 = stmt.executeQuery(sql1);

                while (rs1.next()) {
                    String eventName = rs1.getString("event_name");
                    String description = rs1.getString("description");
                    Blob imageBlob = rs1.getBlob("image");
                    String base64Image = null;

                    if (imageBlob != null) {
                        byte[] imageBytes = imageBlob.getBytes(1, (int) imageBlob.length());
                        base64Image = java.util.Base64.getEncoder().encodeToString(imageBytes);
                    }
            %>
                <div class="event-card">
                    <img src="data:image/jpeg;base64,<%= base64Image != null ? base64Image : "" %>" alt="Event Image">
                    <div class="card-content">
                        <h3><%= eventName %></h3>
                        <p><%= description.length() > 100 ? description.substring(0, 100) + "..." : description %></p>
                    </div>
                </div>
            <%
                }
                rs1.close();
                stmt.close();
            %>
        </div>
    </div>

    <div class="event-section">
        <div class="section-header">
            <h2>Comedy Shows</h2>
            <a class="view-all-link" href="display_events.jsp?category_id=2">View All Events →</a>
        </div>
        <div class="event-container">
            <%
                String sql2 = "SELECT * FROM events WHERE category_id = 2 LIMIT 3"; 
                stmt = conn.createStatement();
                ResultSet rs2 = stmt.executeQuery(sql2);

                while (rs2.next()) {
                    String eventName = rs2.getString("event_name");
                    String description = rs2.getString("description");
                    Blob imageBlob = rs2.getBlob("image");
                    String base64Image = null;

                    if (imageBlob != null) {
                        byte[] imageBytes = imageBlob.getBytes(1, (int) imageBlob.length());
                        base64Image = java.util.Base64.getEncoder().encodeToString(imageBytes);
                    }
            %>
                <div class="event-card">
                    <img src="data:image/jpeg;base64,<%= base64Image != null ? base64Image : "" %>" alt="Event Image">
                    <div class="card-content">
                        <h3><%= eventName %></h3>
                        <p><%= description.length() > 100 ? description.substring(0, 100) + "..." : description %></p>
                    </div>
                </div>
            <%
                }
                rs2.close();
                stmt.close();
            %>
        </div>
    </div>

    <div class="event-section">
        <div class="section-header">
            <h2>Music Shows</h2>
            <a class="view-all-link" href="display_events.jsp?category_id=3">View All Events →</a>
        </div>
        <div class="event-container">
            <%
                String sql3 = "SELECT * FROM events WHERE category_id = 3 LIMIT 3"; 
                stmt = conn.createStatement();
                ResultSet rs3 = stmt.executeQuery(sql3);

                while (rs3.next()) {
                    String eventName = rs3.getString("event_name");
                    String description = rs3.getString("description");
                    Blob imageBlob = rs3.getBlob("image");
                    String base64Image = null;

                    if (imageBlob != null) {
                        byte[] imageBytes = imageBlob.getBytes(1, (int) imageBlob.length());
                        base64Image = java.util.Base64.getEncoder().encodeToString(imageBytes);
                    }
            %>
                <div class="event-card">
                    <img src="data:image/jpeg;base64,<%= base64Image != null ? base64Image : "" %>" alt="Event Image">
                    <div class="card-content">
                        <h3><%= eventName %></h3>
                        <p><%= description.length() > 100 ? description.substring(0, 100) + "..." : description %></p>
                    </div>
                </div>
            <%
                }
                rs3.close();
                stmt.close();
            %>
        </div>
    </div>

    <div class="event-section">
        <div class="section-header">
            <h2>Dance Shows</h2>
            <a class="view-all-link" href="display_events.jsp?category_id=5">View All Events →</a>
        </div>
        <div class="event-container">
            <%
                String sql5 = "SELECT * FROM events WHERE category_id = 5 LIMIT 3"; 
                stmt = conn.createStatement();
                ResultSet rs5 = stmt.executeQuery(sql5);

                while (rs5.next()) {
                    String eventName = rs5.getString("event_name");
                    String description = rs5.getString("description");
                    Blob imageBlob = rs5.getBlob("image");
                    String base64Image = null;

                    if (imageBlob != null) {
                        byte[] imageBytes = imageBlob.getBytes(1, (int) imageBlob.length());
                        base64Image = java.util.Base64.getEncoder().encodeToString(imageBytes);
                    }
            %>
                <div class="event-card">
                    <img src="data:image/jpeg;base64,<%= base64Image != null ? base64Image : "" %>" alt="Event Image">
                    <div class="card-content">
                        <h3><%= eventName %></h3>
                        <p><%= description.length() > 100 ? description.substring(0, 100) + "..." : description %></p>
                    </div>
                </div>
            <%
                }
                rs5.close();
                stmt.close();
            %>
        </div>
    </div>

    <div class="event-section">
        <div class="section-header">
            <h2>Screenings</h2>
            <a class="view-all-link" href="display_events.jsp?category_id=6">View All Events →</a>
        </div>
        <div class="event-container">
            <%
                String sql6 = "SELECT * FROM events WHERE category_id = 6 LIMIT 3"; 
                stmt = conn.createStatement();
                ResultSet rs6 = stmt.executeQuery(sql6);

                while (rs6.next()) {
                    String eventName = rs6.getString("event_name");
                    String description = rs6.getString("description");
                    Blob imageBlob = rs6.getBlob("image");
                    String base64Image = null;

                    if (imageBlob != null) {
                        byte[] imageBytes = imageBlob.getBytes(1, (int) imageBlob.length());
                        base64Image = java.util.Base64.getEncoder().encodeToString(imageBytes);
                    }
            %>
                <div class="event-card">
                    <img src="data:image/jpeg;base64,<%= base64Image != null ? base64Image : "" %>" alt="Event Image">
                    <div class="card-content">
                        <h3><%= eventName %></h3>
                        <p><%= description.length() > 100 ? description.substring(0, 100) + "..." : description %></p>
                    </div>
                </div>
            <%
                }
                rs6.close();
                stmt.close();
            %>
        </div>
    </div>

    <%
            if (conn != null) conn.close();
        } catch (Exception e) {
            e.printStackTrace();
        }
    %>

</body>
</html>