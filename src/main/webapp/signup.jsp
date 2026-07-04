<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>BookMyShow | Sign-up</title>
    <style>
    .auth-switch-link {
    display: block;
    text-align: center;
    margin-top: 1.5rem;
    color: var(--text-muted, #94a3b8);
    text-decoration: none;
    font-size: 0.9rem;
    font-weight: 500;
    transition: color 0.2s ease;
}
.auth-switch-link span {
    color: var(--accent, #dc2626);
    font-weight: 700;
}
.auth-switch-link:hover {
    color: #ffffff;
}
        :root {
            --bg-color: #0f172a;
            --card-bg: #1e293b;
            --accent: #dc2626;
            --accent-hover: #b91c1c;
            --text: #f8fafc;
            --input-border: #334155;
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
    </style>
</head>
<body>

    <div class="form-container">
        <h2>BOOK<span>MY</span>SHOW</h2>
        <form action="SignupServlet" method="post">
            <label for="username">Username</label>
            <input type="text" id="username" name="username" required>

            <label for="email">Email Address</label>
            <input type="email" id="email" name="email" required>

            <label for="password">Password</label>
            <input type="password" id="password" name="password" required>

            <label for="age">Age</label>
            <input type="number" id="age" name="age" required>

            <label for="location">Location</label>
            <input type="text" id="location" name="location" required>

            <button type="submit">Create Account</button>
            
            
        </form>
        
        <form action="SignupServlet" method="post">
           
            
            <a href="login.jsp" class="auth-switch-link">
                Already have an account? <span>Login here</span>
            </a>
        </form>
    </div>

</body>
</html>