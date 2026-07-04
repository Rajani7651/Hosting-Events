<%-- 
    Document   : login.jsp
    Created on : 2 Oct 2024, 3:23:04 pm
    Author     : Tasneem
--%>
<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>BookMyShow | Login</title>
    <style>
        :root {
            --bg-color: #0f172a;
            --card-bg: #1e293b;
            --accent: #dc2626;
            --accent-hover: #b91c1c;
            --text: #f8fafc;
            --input-border: #334155;
            --error-bg: #451a1a;
            --error-text: #f87171;
        }
        body {
            font-family: 'Segoe UI', system-ui, sans-serif;
            background-color: var(--bg-color);
            color: var(--text);
            margin: 0;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
        }
        .form-container {
            width: 100%;
            max-width: 400px;
            background-color: var(--card-bg);
            padding: 2.5rem;
            border-radius: 16px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.5);
            border: 1px solid #233147;
        }
        h2 {
            margin: 0 0 1.5rem 0;
            font-size: 2rem;
            font-weight: 700;
            text-align: center;
            color: var(--text);
        }
        h2 span { color: var(--accent); }
        label {
            display: block;
            margin-bottom: 6px;
            font-size: 0.9rem;
            color: #94a3b8;
        }
        input {
            width: 100%;
            padding: 12px;
            margin-bottom: 20px;
            background: #0f172a;
            border: 1px solid var(--input-border);
            border-radius: 8px;
            color: white;
            font-size: 1rem;
            box-sizing: border-box;
            transition: border-color 0.2s;
        }
        input:focus {
            outline: none;
            border-color: var(--accent);
        }
        button {
            width: 100%;
            padding: 14px;
            background-color: var(--accent);
            color: white;
            border: none;
            border-radius: 8px;
            font-size: 1rem;
            font-weight: 600;
            cursor: pointer;
            transition: background 0.2s, transform 0.1s;
        }
        button:hover { background-color: var(--accent-hover); }
        button:active { transform: scale(0.98); }
        
        .error {
            background-color: var(--error-bg);
            color: var(--error-text);
            border: 1px solid #7f1d1d;
            padding: 10px 14px;
            border-radius: 8px;
            margin-bottom: 20px;
            font-size: 0.9rem;
            text-align: center;
        }
    </style>
</head>
<body>

    <div class="form-container">
        <h2>BOOK<span>MY</span>SHOW</h2>

        <form action="LoginServlet" method="post">
            <% 
                // Display error message if login fails
                String errorMessage = (String) request.getAttribute("errorMessage");
                if (errorMessage != null) {
            %>
            <div class="error">⚠️ <%= errorMessage %></div>
            <% } %>

            <label for="username">Email Id</label>
            <input type="text" id="email" name="email" required>

            <label for="password">Password</label>
            <input type="password" id="password" name="password" required>

            <button type="submit">Login</button>
        </form>
        <form action="LoginServlet" method="post">
           
            <a href="signup.jsp" class="auth-switch-link">
                Don't have an account yet? <span>Register here</span>
            </a>
        </form>
    </div>

</body>
</html>