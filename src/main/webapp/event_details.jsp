<%@ page import="java.sql.*" %>
<%@ page import="java.io.*" %>
<%@ page import="java.util.Base64" %>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>


<%@ page import="java.io.*, java.net.*, java.net.http.*, java.nio.charset.StandardCharsets, java.time.*" %>


<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>NextFest | Event Details</title>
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
            margin: 0;
            padding: 0;
            font-family: 'Plus Jakarta Sans', system-ui, -apple-system, sans-serif;
            background-color: var(--bg);
            color: var(--text);
            line-height: 1.5;
            overflow-x: hidden;
        }

        /* Glassmorphic Navbar */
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

        .nav-links a:hover {
            color: var(--text);
        }

        /* Immersive Top Header Banner */
        .header {
            text-align: center;
            padding: 5rem 1.5rem 3rem 1.5rem;
            background: radial-gradient(circle at center, #1e1b4b 0%, var(--bg) 65%);
        }

        .header h1 {
            margin: 0;
            font-size: 3.5rem;
            font-weight: 800;
            letter-spacing: -1px;
            background: linear-gradient(to right, #ffffff, #cbd5e1);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        /* Premium Split Box Layout Container */
        .event-container {
            max-width: 1140px;
            margin: 0 auto 5rem auto;
            background-color: var(--card-bg);
            border-radius: 24px;
            border: 1px solid var(--border);
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.4);
            overflow: hidden;
            display: flex;
        }

        .image-container {
            width: 45%;
            min-height: 450px;
            background-color: #0f172a;
            position: relative;
        }

        .image-container img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            display: block;
        }

        .details-container {
            width: 55%;
            padding: 3rem;
            display: flex;
            flex-direction: column;
            justify-content: center;
        }

        .details-container h2 {
            font-size: 2.5rem;
            font-weight: 800;
            color: var(--text);
            margin: 0 0 1.5rem 0;
            line-height: 1.2;
            letter-spacing: -0.5px;
        }

        /* Redesigned Metadata List Tags */
        .meta-item {
            display: flex;
            align-items: center;
            gap: 1rem;
            font-size: 1.1rem;
            margin-bottom: 1rem;
        }

        .date-time {
            color: #fbbf24; /* Warm Amber */
            font-weight: 600;
        }

        .location {
            color: #34d399; /* Vibrant Green */
            font-weight: 600;
        }

        .meta-item i {
            width: 24px;
            font-size: 1.25rem;
            text-align: center;
        }

        .description-text {
            color: var(--text-muted);
            font-size: 1.05rem;
            line-height: 1.7;
            margin: 1.5rem 0 2.5rem 0;
            border-top: 1px solid var(--border);
            padding-top: 1.5rem;
        }

        /* Clean Functional Form Button Formats */
        .book-form {
            margin: 0;
            padding: 0;
        }

        .book-now-button {
            width: auto;
            background-color: var(--accent);
            color: white;
            padding: 1rem 2.5rem;
            border: none;
            border-radius: 12px;
            font-size: 1.25rem;
            font-weight: 700;
            cursor: pointer;
            box-shadow: 0 8px 20px var(--glow);
            transition: all 0.25s cubic-bezier(0.4, 0, 0.2, 1);
            display: inline-flex;
            align-items: center;
            gap: 0.75rem;
        }

        .book-now-button:hover {
            background-color: var(--accent-hover);
            transform: translateY(-2px);
            box-shadow: 0 12px 28px rgba(244, 63, 94, 0.35);
        }

        .book-now-button:active {
            transform: translateY(0);
        }

        /* Layout Fluid Adaptability breakpoints */
        @media (max-width: 900px) {
            .event-container {
                flex-direction: column;
                margin: 0 1.5rem 3rem 1.5rem;
            }
            .image-container, .details-container {
                width: 100%;
            }
            .image-container {
                min-height: 300px;
                height: 350px;
            }
            .details-container {
                padding: 2rem;
            }
            .header h1 {
                font-size: 2.5rem;
            }
        }
        
        
        
        .map-container{
    margin-top:25px;
}

.map-container h3{
    color:#fff;
    margin-bottom:12px;
}

.map-container iframe{
    width:100%;
    border:none;
    border-radius:15px;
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

<div class="header">
    <h1>Explore Experiences</h1>
</div>

<%
    String eventName = request.getParameter("event_name");
    int eventId = 0; // Extracted variable definition to retain primary key context mapping
    String description = "";
    String dateTime = "";
    String location = "";
    String base64Image = null;

    // Database connection
    Connection conn = null;
    PreparedStatement stmt = null;
    ResultSet rs = null;

    try {
        Class.forName("com.mysql.cj.jdbc.Driver");
        conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/events_db", "root", "123456");

        // Query to get event details by name
        String sql = "SELECT * FROM events WHERE event_name = ?";
        stmt = conn.prepareStatement(sql);
        stmt.setString(1, eventName);
        rs = stmt.executeQuery();

        if (rs.next()) {
            eventId = rs.getInt("event_id"); // Pulling event_id directly from the record
            description = rs.getString("description");
            dateTime = rs.getString("date_time");
            location = rs.getString("location");
            Blob imageBlob = rs.getBlob("image");

            if (imageBlob != null) {
                byte[] imageBytes = imageBlob.getBytes(1, (int) imageBlob.length());
                base64Image = Base64.getEncoder().encodeToString(imageBytes);
            }
        }

    } catch (Exception e) {
        e.printStackTrace();
    } finally {
        if (rs != null) rs.close();
        if (stmt != null) stmt.close();
        if (conn != null) conn.close();
    }
%>




<%
    // 1. BACKEND CONTROL LAYER
    String cityParam = location;
    String apiKey = "279ce4af88bf295e91d320f35da50579"; // Paste your 32-character token here
    String weatherData = null;
    String temperature = "—";

    if (cityParam != null && !cityParam.trim().isBlank()) {
        try {
            // Encode spaces to prevent broken URLs (e.g. "New York" to "New+York")
            String encodedCity = URLEncoder.encode(cityParam.trim(), StandardCharsets.UTF_8);
            String apiUrl = "https://api.openweathermap.org/data/2.5/weather?q=" + encodedCity + "&appid=" + apiKey + "&units=metric";
            
            
            // Send backend outbound request
            HttpClient client = HttpClient.newHttpClient();
            HttpRequest backendRequest = HttpRequest.newBuilder().uri(URI.create(apiUrl)).GET().build();
            HttpResponse<String> backendResponse = client.send(backendRequest, HttpResponse.BodyHandlers.ofString());
            
            
            if (backendResponse.statusCode() == 200) {
                weatherData = backendResponse.body();
                // Simple parsing to pull out the temperature value
                int tempIndex = weatherData.indexOf("\"temp\":");
                if (tempIndex != -1) {
                    int start = tempIndex + 7;
                    int end = weatherData.indexOf(",", start);
                    temperature = weatherData.substring(start, end) + " °C";
                }
            }
        } catch (Exception e) {
            weatherData = "Error: " + e.getMessage();
        }
    }

    %>
    
            
<%
String googleMapApiKey = "AIzaSyD0I_X-aRbhVKEgsmQFqh9NBBRJMYrgWTk";

String mapUrl = "";

if(location != null && !location.trim().isEmpty()){
    mapUrl = "https://www.google.com/maps/embed/v1/place?key="+ googleMapApiKey+ "&q=" + URLEncoder.encode(location, "UTF-8");
}
%>
    
    
  
<div class="event-container">
    <div class="image-container">
        <% if (base64Image != null) { %>
            <img src="data:image/jpeg;base64,<%= base64Image %>" alt="Event Image">
        <% } else { %>
            <img src="https://via.placeholder.com/600x400?text=Event+Image+Not+Available" alt="Event Image">
        <% } %>
    </div>
    
    <div class="details-container">
        <h2><%= eventName != null ? eventName : "Unknown Event" %></h2>
        
        <div class="meta-item date-time">
            <i class="fa-regular fa-calendar-days"></i>
            <span>Date & Time: <%= dateTime %></span>
        </div>
        
        <div class="meta-item location">
            <i class="fa-solid fa-location-dot"></i>
            <span>Location: <%= location %></span>
        </div>
        
         <p><strong>Temperature:</strong> <%= temperature %></p>
         
         
         
         
     
         <div class="map-container">
    <h3>Location Map</h3>

    <iframe
        width="100%"
        height="300"
        style="border:0;border-radius:15px;"
        loading="lazy"
        allowfullscreen
        src="https://www.google.com/maps?q=<%= URLEncoder.encode(location, "UTF-8") %>&output=embed">
    </iframe>

</div>
         
 
         
        
        <p class="description-text"><%= description %></p>

        <form action="booknow.jsp" method="GET" class="book-form">
            <input type="hidden" name="event_name" value="<%= eventName %>">
            <input type="hidden" name="event_id" value="<%= eventId %>">
            
            
                      
            
            <button type="submit" class="book-now-button">
                Book Tickets Now <i class="fa-solid fa-arrow-right"></i>
            </button>
        </form>
    </div>
</div>

</body>
</html>