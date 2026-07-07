<%@ page import="java.sql.*" %>
<%@ page import="java.io.*" %>
<%@ page import="java.util.Base64" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>NextFest | Discover Recommended Events</title>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;500;600;700;800&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css">
    
    <style>
        :root {
            --bg: #0b0f17;
            --card-bg: #161f30;
            --accent: #f43f5e;
            --accent-hover: #e11d48;
            --text: #f8fafc;
            --text-muted: #94a3b8;
            --border: rgba(255, 255, 255, 0.08);
            --glow: rgba(244, 63, 94, 0.15);
        }

        body {
            font-family: 'Plus Jakarta Sans', system-ui, -apple-system, sans-serif;
            background-color: var(--bg);
            color: var(--text);
            margin: 0;
            padding: 0;
            overflow-x: hidden;
            line-height: 1.5;
        }

        /* Premium Navbar Integration */
        .navbar {
            background-color: rgba(11, 15, 23, 0.75);
            backdrop-filter: blur(16px);
            -webkit-backdrop-filter: blur(16px);
            padding: 1.25rem 2.5rem;
            display: flex;
            justify-content: space-between;
            align-items: center;
            border-bottom: 1px solid var(--border);
            position: sticky;
            top: 0;
            z-index: 1000;
        }

        .navbar .logo {
            font-size: 1.75rem;
            font-weight: 800;
            color: var(--text);
            letter-spacing: -0.5px;
            text-decoration: none;
            display: flex;
            align-items: center;
            gap: 0.5rem;
        }

        .navbar .logo span {
            color: var(--accent);
            text-shadow: 0 0 15px var(--glow);
        }

        .nav-links a {
            color: var(--text-muted);
            text-decoration: none;
            font-size: 0.95rem;
            margin-left: 28px;
            font-weight: 600;
            transition: all 0.25s ease;
        }

        .nav-links a:hover, .nav-links a.active {
            color: var(--text);
        }

        .container {
            max-width: 1200px;
            margin: 0 auto;
            padding: 4rem 1.5rem;
        }

        /* Filter Section Layout */
        .header-section {
            display: flex;
            justify-content: space-between;
            align-items: center;
            margin-bottom: 3rem;
            border-bottom: 1px solid var(--border);
            padding-bottom: 1.5rem;
            flex-wrap: wrap;
            gap: 1.5rem;
        }

        h1 { 
            margin: 0; 
            font-size: 2.2rem; 
            font-weight: 800; 
            letter-spacing: -0.5px;
            background: linear-gradient(to right, #ffffff, #cbd5e1);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }
        
        .dropdown select {
            padding: 12px 24px;
            font-size: 0.95rem;
            font-weight: 600;
            background-color: var(--card-bg);
            color: white;
            border: 1px solid var(--border);
            border-radius: 12px;
            cursor: pointer;
            outline: none;
            transition: all 0.25s ease;
            box-shadow: 0 4px 12px rgba(0,0,0,0.1);
        }

        .dropdown select:hover, .dropdown select:focus {
            border-color: var(--accent);
            box-shadow: 0 0 15px var(--glow);
        }

        /* Immersive Grid System */
        .event-grid {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(340px, 1fr));
            gap: 2.5rem;
        }

        .event-card {
            background-color: var(--card-bg);
            border-radius: 20px;
            overflow: hidden;
            box-shadow: 0 15px 35px rgba(0,0,0,0.3);
            border: 1px solid var(--border);
            transition: transform 0.3s cubic-bezier(0.4, 0, 0.2, 1), border-color 0.3s;
            display: flex;
            flex-direction: column;
        }

        .event-card:hover {
            transform: translateY(-8px);
            border-color: var(--accent);
        }

        .image-wrapper {
            width: 100%;
            height: 220px;
            position: relative;
            background: #0f172a;
        }

        .event-card img {
            width: 100%;
            height: 100%;
            object-fit: cover;
        }

        /* Interactive Category Overlay Label */
        .card-badge {
            position: absolute;
            top: 15px;
            left: 15px;
            background-color: rgba(11, 15, 23, 0.75);
            backdrop-filter: blur(8px);
            border: 1px solid var(--border);
            color: var(--accent);
            padding: 6px 14px;
            border-radius: 50px;
            font-size: 0.75rem;
            font-weight: 700;
            text-transform: uppercase;
            letter-spacing: 0.5px;
        }

        .event-details { 
            padding: 1.75rem; 
            display: flex;
            flex-direction: column;
            flex-grow: 1;
        }

        .event-details h2 { 
            margin: 0 0 0.75rem 0; 
            font-size: 1.4rem; 
            color: white; 
            font-weight: 700;
            letter-spacing: -0.3px;
        }

        .event-details p { 
            color: var(--text-muted); 
            font-size: 0.95rem; 
            line-height: 1.6; 
            margin: 0 0 1.5rem 0; 
            flex-grow: 1;
        }

        /* Card Meta Information */
        .card-meta-info {
            display: flex;
            flex-direction: column;
            gap: 0.5rem;
            margin-bottom: 1.5rem;
            border-top: 1px solid var(--border);
            padding-top: 1rem;
            font-size: 0.85rem;
            font-weight: 500;
        }

        .meta-line {
            display: flex;
            align-items: center;
            gap: 0.6rem;
        }

        .meta-line.time { color: #fbbf24; }
        .meta-line.loc { color: #34d399; }

        /* Action View Anchor Link */
        .view-btn {
            background-color: rgba(255, 255, 255, 0.04);
            border: 1px solid var(--border);
            color: white;
            text-align: center;
            text-decoration: none;
            padding: 12px;
            border-radius: 10px;
            font-weight: 700;
            font-size: 0.95rem;
            transition: all 0.25s ease;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 0.5rem;
        }

        .view-btn:hover {
            background-color: var(--accent);
            border-color: var(--accent);
            box-shadow: 0 8px 20px var(--glow);
        }

        /* Empty State Warning Card */
        .empty-state {
            grid-column: 1 / -1;
            background-color: var(--card-bg);
            border: 1px solid var(--border);
            border-radius: 20px;
            padding: 4rem 2rem;
            text-align: center;
        }

        .empty-state i {
            font-size: 3rem;
            color: var(--text-muted);
            margin-bottom: 1rem;
        }

        @media (max-width: 600px) {
            .header-section { flex-direction: column; align-items: flex-start; }
            .dropdown, .dropdown select { width: 100%; }
        }
    </style>
</head>
<body>

<div class="navbar">
    <a href="index.jsp" class="logo">NEXT<span>FEST</span></a>
    <div class="nav-links">
        <a href="index.jsp">Home</a>
        <a href="about.jsp">About</a>
        <a href="contact.jsp">Contact</a>
    </div>
</div>

<div class="container">
    <div class="header-section">
        <h1>Explore Recommended Events</h1>
        <div class="dropdown">
            <form method="GET" action="recommendation.jsp">
                <select name="location" id="location" onchange="this.form.submit()">
                    <option value="">🗺️ All Locations</option>
                    <%
                        String selectedLocation = request.getParameter("location");
                        Connection conn = null;
                        Statement stmt = null;
                        ResultSet rs = null;
                        try {
                            Class.forName("com.mysql.cj.jdbc.Driver");
                            // Standardized database context location pathing rules
                            conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/events_db", "root", "123456");
                            String sql = "SELECT DISTINCT location FROM events WHERE location IS NOT NULL AND location != ''";
                            stmt = conn.createStatement();
                            rs = stmt.executeQuery(sql);
                            while (rs.next()) {
                                String locOpt = rs.getString("location");
                                // Preserves context drop selections visually inside the view box 
                                String isSelected = (locOpt.equals(selectedLocation)) ? "selected" : "";
                    %>
                                <option value="<%= locOpt %>" <%= isSelected %>><%= locOpt %></option>
                    <%
                            }
                        } catch (Exception e) { e.printStackTrace(); }
                        finally { if (rs != null) rs.close(); if (stmt != null) stmt.close(); }
                    %>
                </select>
            </form>
        </div>
    </div>

    <div class="event-grid">
        <%
            PreparedStatement ps = null;
            try {
                String sql;
                // If no specific drop values are initialized, it preloads all records by default
                if (selectedLocation != null && !selectedLocation.isEmpty()) {
                    sql = "SELECT * FROM events WHERE location = ?";
                    ps = conn.prepareStatement(sql);
                    ps.setString(1, selectedLocation);
                } else {
                    sql = "SELECT * FROM events";
                    ps = conn.prepareStatement(sql);
                }
                
                rs = ps.executeQuery();
                boolean dataExists = false;

                while (rs.next()) {
                    dataExists = true;
                    String eventName = rs.getString("event_name");
                    String description = rs.getString("description");
                    String category = rs.getString("category");
                    String dateTime = rs.getString("date_time");
                    String itemLocation = rs.getString("location");
                    Blob imageBlob = rs.getBlob("image");
                    String base64Image = null;

                    if (imageBlob != null) {
                        byte[] imageBytes = imageBlob.getBytes(1, (int) imageBlob.length());
                        base64Image = Base64.getEncoder().encodeToString(imageBytes);
                    }
        %>
                    <div class="event-card">
                        <div class="image-wrapper">
                            <% if (base64Image != null) { %>
                                <img src="data:image/jpeg;base64,<%= base64Image %>" alt="Event Poster">
                            <% } else { %>
                                <img src="https://via.placeholder.com/600x400?text=No+Poster+Found" alt="Event Poster">
                            <% } %>
                            <span class="card-badge">
                                <i class="fa-solid fa-layer-group"></i> <%= (category != null) ? category : "Event" %>
                            </span>
                        </div>
                        <div class="event-details">
                            <h2><%= eventName %></h2>
                            <p><%= description.length() > 90 ? description.substring(0, 90) + "..." : description %></p>
                            
                            <div class="card-meta-info">
                                <div class="meta-line time">
                                    <i class="fa-regular fa-calendar-days"></i> <span><%= dateTime %></span>
                                </div>
                                <div class="meta-line loc">
                                    <i class="fa-solid fa-location-dot"></i> <span><%= itemLocation %></span>
                                </div>
                            </div>

                            <!-- Seamless contextual action anchor pointing to your Event Details page handler -->
                            <a href="eventdetails.jsp?event_name=<%= java.net.URLEncoder.encode(eventName, "UTF-8") %>" class="view-btn">
                                View Details <i class="fa-solid fa-arrow-right"></i>
                            </a>
                        </div>
                    </div>
        <%
                }
                
                if (!dataExists) {
        %>
                    <div class="empty-state">
                        <i class="fa-regular fa-folder-open"></i>
                        <h3>No Events Found</h3>
                        <p>We couldn't find any upcoming listings matched under "<%= selectedLocation %>" right now.</p>
                    </div>
        <%
                }
            } catch (Exception e) { 
                e.printStackTrace(); 
            } finally { 
                if (rs != null) rs.close(); 
                if (ps != null) ps.close(); 
                if (conn != null) conn.close(); 
            }
        %>
    </div>
</div>

</body>
</html>