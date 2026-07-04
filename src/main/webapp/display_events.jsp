<%@ page import="java.sql.*" %>
<%@ page import="java.net.URLEncoder" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <title>NextFest | Catalog View</title>
    <link href="https://fonts.googleapis.com/css2?family=Plus+Jakarta+Sans:wght@400;600;800&display=swap" rel="stylesheet">
    <style>
        body { font-family: 'Plus Jakarta Sans', sans-serif; background-color: #0b0f17; color: #f8fafc; margin: 0; padding: 2rem; }
        .catalog-container { max-width: 1200px; margin: 0 auto; }
        .back-btn { color: #f43f5e; text-decoration: none; font-weight: 600; display: inline-block; margin-bottom: 2rem; }
        .grid { display: grid; grid-template-columns: repeat(auto-fill, minmax(300px, 1fr)); gap: 2rem; }
        .card { background: #161f30; border-radius: 12px; padding: 1rem; border: 1px solid rgba(255,255,255,0.08); }
        .card img { width: 100%; height: 200px; object-fit: cover; border-radius: 8px; }
        .card h3 { margin: 1rem 0 0.5rem; color: #fff; }
        .card p { color: #94a3b8; font-size: 0.9rem; }
    </style>
</head>
<body>
    <div class="catalog-container">
        <a href="index.jsp" class="back-btn">← Back to Main Feed</a>
        <h2>Filtered Catalog</h2>
        <div class="grid">
        <%
            String catId = request.getParameter("category_id");
            if(catId != null) {
                try {
                    Class.forName("com.mysql.cj.jdbc.Driver");
                    Connection conn = DriverManager.getConnection("jdbc:mysql://localhost:3306/events_db", "root", "123456");
                    String sql = "SELECT * FROM events WHERE category_id = ?";
                    PreparedStatement pstmt = conn.prepareStatement(sql);
                    pstmt.setInt(1, Integer.parseInt(catId));
                    ResultSet rs = pstmt.executeQuery();
                    while(rs.next()) {
                        String name = rs.getString("event_name");
                        String desc = rs.getString("description");
                        Blob blob = rs.getBlob("image");
                        String base64 = "";
                        if (blob != null) {
                            byte[] bytes = blob.getBytes(1, (int) blob.length());
                            base64 = java.util.Base64.getEncoder().encodeToString(bytes);
                        }
        %>
                        <div class="card">
                            <img src="data:image/jpeg;base64,<%= base64 %>" alt="Event">
                            <h3><%= name %></h3>
                            <p><%= desc %></p>
                        </div>
        <%
                    }
                    conn.close();
                } catch(Exception e) { e.printStackTrace(); }
            }
        %>
        </div>
    </div>
</body>
</html>