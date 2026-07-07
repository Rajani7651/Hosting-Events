<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>NextFest | About Us</title>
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
            line-height: 1.6;
            overflow-x: hidden;
        }

        /* Shared Glassmorphic Navbar */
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

        /* Core Header Section */
        .about-header {
            text-align: center;
            padding: 6rem 1.5rem 4rem 1.5rem;
            background: radial-gradient(circle at center, #1e1b4b 0%, var(--bg) 70%);
        }

        .about-header h1 {
            margin: 0 0 1rem 0;
            font-size: 3.5rem;
            font-weight: 800;
            letter-spacing: -1px;
            background: linear-gradient(to right, #ffffff, #cbd5e1);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .about-header p {
            max-width: 600px;
            margin: 0 auto;
            color: var(--text-muted);
            font-size: 1.2rem;
        }

        /* Content Sections Layout Grid */
        .container {
            max-width: 1140px;
            margin: 0 auto;
            padding: 0 1.5rem 5rem 1.5rem;
        }

        /* Stats Grid Showcase */
        .stats-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 1.5rem;
            margin-bottom: 5rem;
        }

        .stat-card {
            background-color: var(--card-bg);
            border: 1px solid var(--border);
            border-radius: 20px;
            padding: 2.5rem;
            text-align: center;
            box-shadow: 0 10px 30px rgba(0,0,0,0.2);
        }

        .stat-card h3 {
            margin: 0;
            font-size: 3rem;
            font-weight: 800;
            color: var(--accent);
            text-shadow: 0 0 20px var(--glow);
        }

        .stat-card p {
            margin: 0.5rem 0 0 0;
            color: var(--text-muted);
            font-weight: 600;
            font-size: 1rem;
            text-transform: uppercase;
            letter-spacing: 1px;
        }

        /* Features/Pillars Row section layout */
        .section-title {
            text-align: center;
            font-size: 2.25rem;
            font-weight: 800;
            margin-bottom: 3rem;
            letter-spacing: -0.5px;
        }

        .features-grid {
            display: grid;
            grid-template-columns: repeat(3, 1fr);
            gap: 2rem;
        }

        .feature-box {
            background-color: var(--card-bg);
            border: 1px solid var(--border);
            border-radius: 24px;
            padding: 3rem 2rem;
            transition: all 0.3s ease;
            position: relative;
        }

        .feature-box:hover {
            transform: translateY(-5px);
            border-color: rgba(244, 63, 94, 0.3);
            box-shadow: 0 15px 35px rgba(244, 63, 94, 0.05);
        }

        .feature-icon {
            background: rgba(244, 63, 94, 0.1);
            color: var(--accent);
            width: 60px;
            height: 60px;
            border-radius: 16px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.75rem;
            margin-bottom: 1.5rem;
            border: 1px solid rgba(244, 63, 94, 0.2);
        }

        .feature-box h4 {
            margin: 0 0 1rem 0;
            font-size: 1.35rem;
            font-weight: 700;
        }

        .feature-box p {
            margin: 0;
            color: var(--text-muted);
            font-size: 1rem;
            line-height: 1.6;
        }

        /* Fluid Breakpoint adaptability rules */
        @media (max-width: 900px) {
            .stats-grid, .features-grid {
                grid-template-columns: 1fr;
                gap: 1.5rem;
            }
            .about-header h1 {
                font-size: 2.75rem;
            }
        }
    </style>
</head>
<body>

<div class="navbar">
    <a href="index.jsp" class="logo">NEXT<span>FEST</span></a>
    <div class="nav-links">
        <a href="index.jsp">Home</a>
        <a href="about.jsp" class="active">About</a>
        <a href="contact.jsp">Contact</a>
    </div>
</div>

<div class="about-header">
    <h1>Our Story & Mission</h1>
    <p>NextFest is a premium entertainment discovery and secure reservation application, engineered to streamline ticketing configurations for modern events.</p>
</div>

<div class="container">
    
    <div class="stats-grid">
        <div class="stat-card">
            <h3>150+</h3>
            <p>Live Events</p>
        </div>
        <div class="stat-card">
            <h3>45k+</h3>
            <p>Tickets Reserved</p>
        </div>
        <div class="stat-card">
            <h3>99.9%</h3>
            <p>Booking Uptime</p>
        </div>
    </div>

    <h2 class="section-title">What We Offer</h2>

    <div class="features-grid">
        
        <div class="feature-box">
            <div class="feature-icon">
                <i class="fa-solid fa-compass"></i>
            </div>
            <h4>Seamless Discovery</h4>
            <p>Explore concerts, local festivals, and stand-up shows cataloged efficiently with clean categorical parsing rules directly matching database rows.</p>
        </div>

        <div class="feature-box">
            <div class="feature-icon">
                <i class="fa-solid fa-ticket"></i>
            </div>
            <h4>Instant Ticketing</h4>
            <p>Avoid registration crashes with direct servlet execution pipelines handling input parameters without primary key concurrency conflicts.</p>
        </div>

        <div class="feature-box">
            <div class="feature-icon">
                <i class="fa-solid fa-shield-halved"></i>
            </div>
            <h4>Data Consistency</h4>
            <p>Configured securely with explicit database resource parameters ensuring that tracking details always present flawlessly to the user interface.</p>
        </div>

    </div>
</div>

</body>
</html>