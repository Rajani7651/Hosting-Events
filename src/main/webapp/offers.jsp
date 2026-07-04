<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>BookMyShow | Exclusive Offers</title>
    <style>
        :root {
            --bg: #0f172a;
            --card-bg: #1e293b;
            --accent: #dc2626;
            --text: #f8fafc;
        }
        body {
            margin: 0;
            font-family: 'Segoe UI', system-ui, sans-serif;
            background-color: var(--bg);
            color: var(--text);
        }
        .navbar {
            background-color: var(--card-bg);
            padding: 1.2rem 2rem;
            display: flex;
            justify-content: center;
            border-bottom: 1px solid #334155;
        }
        .navbar a {
            color: #94a3b8;
            text-decoration: none;
            font-size: 1rem;
            margin: 0 20px;
            font-weight: 500;
            transition: color 0.2s;
        }
        .navbar a:hover { color: var(--text); }

        h1 { font-size: 2.5rem; text-align: center; margin: 3rem 0 1rem 0; font-weight: 800;}
        
        .offers-container {
            display: grid;
            grid-template-columns: repeat(auto-fill, minmax(300px, 1fr));
            gap: 2rem;
            max-width: 1200px;
            margin: 0 auto;
            padding: 2rem 1.5rem;
        }
        .offer-card {
            background-color: var(--card-bg);
            padding: 1.8rem;
            border-radius: 14px;
            box-shadow: 0 10px 20px rgba(0,0,0,0.15);
            border: 1px dashed #475569;
            text-align: center;
            display: flex;
            flex-direction: column;
            justify-content: space-between;
        }
        .offer-card h2 { color: white; margin: 0 0 0.75rem 0; font-size: 1.3rem; }
        .offer-card p { color: #94a3b8; font-size: 0.95rem; line-height: 1.5; margin: 0 0 1.5rem 0; }
        
        .offer-code {
            background: #0f172a;
            color: #f43f5e;
            padding: 10px;
            font-size: 1rem;
            font-weight: 700;
            border-radius: 8px;
            border: 1px solid #334155;
            letter-spacing: 1px;
        }
    </style>
</head>
<body>

    <div class="navbar">
        <a href="index.jsp">Home</a>
        <a href="categories.jsp">Categories</a>
        <a href="offers.jsp" style="color: var(--accent); font-weight: 700;">Offers</a>
        <a href="about.jsp">About</a>
    </div>

    <h1>Claim Your Rewards</h1>

    <div class="offers-container">
        <div class="offer-card">
            <h2>Get 20% off on all events</h2>
            <p>Use this coupon to get an exclusive 20% discount on your next booking!</p>
            <div class="offer-code">SAVE20</div>
        </div>

        <div class="offer-card">
            <h2>Buy 1 Get 1 Free</h2>
            <p>Enjoy a special offer for selected events. Grab this coupon now!</p>
            <div class="offer-code">BOGO2024</div>
        </div>

        <div class="offer-card">
            <h2>Flat ₹500 off on any booking</h2>
            <p>Book your favorite event and get a flat ₹500 off with this offer.</p>
            <div class="offer-code">FLAT500</div>
        </div>

        <div class="offer-card">
            <h2>Exclusive 10% off for new users</h2>
            <p>Sign up now and get a special 10% discount on your first booking!</p>
            <div class="offer-code">NEWUSER10</div>
        </div>

        <div class="offer-card">
            <h2>Get ₹300 Cashback</h2>
            <p>Complete your booking and get ₹300 cashback in your wallet.</p>
            <div class="offer-code">CASHBACK300</div>
        </div>
    </div>
</body>
</html>