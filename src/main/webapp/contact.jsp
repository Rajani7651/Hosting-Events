<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>NextFest | Contact Us</title>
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

        .nav-links a:hover, .nav-links a.active {
            color: var(--text);
        }

        /* Top Header Banner */
        .contact-header {
            text-align: center;
            padding: 5rem 1.5rem 3rem 1.5rem;
            background: radial-gradient(circle at center, #1e1b4b 0%, var(--bg) 65%);
        }

        .contact-header h1 {
            margin: 0 0 1rem 0;
            font-size: 3.5rem;
            font-weight: 800;
            letter-spacing: -1px;
            background: linear-gradient(to right, #ffffff, #cbd5e1);
            -webkit-background-clip: text;
            -webkit-text-fill-color: transparent;
        }

        .contact-header p {
            max-width: 600px;
            margin: 0 auto;
            color: var(--text-muted);
            font-size: 1.15rem;
        }

        /* Split Screen Container */
        .contact-container {
            max-width: 1140px;
            margin: 0 auto 5rem auto;
            padding: 0 1.5rem;
            display: grid;
            grid-template-columns: 45% 55%;
            gap: 3rem;
        }

        /* Left Side Info Cards Column */
        .info-column {
            display: flex;
            flex-direction: column;
            gap: 1.5rem;
        }

        .info-card {
            background-color: var(--card-bg);
            border: 1px solid var(--border);
            border-radius: 20px;
            padding: 2rem;
            display: flex;
            gap: 1.5rem;
            align-items: center;
        }

        .icon-wrapper {
            background: rgba(244, 63, 94, 0.1);
            color: var(--accent);
            width: 54px;
            height: 54px;
            border-radius: 14px;
            display: flex;
            align-items: center;
            justify-content: center;
            font-size: 1.5rem;
            border: 1px solid rgba(244, 63, 94, 0.2);
            flex-shrink: 0;
        }

        .info-card h3 {
            margin: 0 0 0.25rem 0;
            font-size: 1.2rem;
            font-weight: 700;
        }

        .info-card p {
            margin: 0;
            color: var(--text-muted);
            font-size: 0.95rem;
        }

        /* Right Side Premium Contact Form Card */
        .form-card {
            background-color: var(--card-bg);
            border: 1px solid var(--border);
            border-radius: 24px;
            padding: 3rem;
            box-shadow: 0 20px 40px rgba(0, 0, 0, 0.3);
        }

        .form-group {
            margin-bottom: 1.5rem;
        }

        .form-group label {
            display: block;
            margin-bottom: 0.5rem;
            font-size: 0.9rem;
            font-weight: 600;
            color: var(--text-muted);
        }

        .form-control {
            width: 100%;
            background-color: rgba(11, 15, 23, 0.6);
            border: 1px solid var(--border);
            border-radius: 10px;
            padding: 0.85rem 1rem;
            color: var(--text);
            font-family: inherit;
            font-size: 1rem;
            box-sizing: border-box;
            transition: all 0.25s ease;
        }

        .form-control:focus {
            outline: none;
            border-color: var(--accent);
            box-shadow: 0 0 10px rgba(244, 63, 94, 0.1);
        }

        textarea.form-control {
            resize: vertical;
            min-height: 120px;
        }

        .submit-button {
            width: 100%;
            background-color: var(--accent);
            color: white;
            padding: 1rem;
            border: none;
            border-radius: 12px;
            font-size: 1.1rem;
            font-weight: 700;
            cursor: pointer;
            box-shadow: 0 8px 20px var(--glow);
            transition: all 0.25s ease;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 0.5rem;
        }

        .submit-button:hover {
            background-color: var(--accent-hover);
            transform: translateY(-2px);
            box-shadow: 0 12px 28px rgba(244, 63, 94, 0.35);
        }

        /* Layout Grid Fluid Adaptability rules */
        @media (max-width: 900px) {
            .contact-container {
                grid-template-columns: 1fr;
                gap: 2rem;
            }
            .contact-header h1 {
                font-size: 2.75rem;
            }
            .form-card {
                padding: 2rem;
            }
        }
    </style>
</head>
<body>

<div class="navbar">
    <a href="index.jsp" class="logo">NEXT<span>FEST</span></a>
    <div class="nav-links">
        <a href="index.jsp">Home</a>
        <a href="about.jsp">About</a>
        <a href="contact.jsp" class="active">Contact</a>
    </div>
</div>

<div class="contact-header">
    <h1>Get in Touch</h1>
    <p>Have questions about ticket distributions, venue alignments, or running your own event? Drop a query below.</p>
</div>

<div class="contact-container">
    
    <!-- Info Metadata Column Block -->
    <div class="info-column">
        
        <div class="info-card">
            <div class="icon-wrapper">
                <i class="fa-solid fa-envelope"></i>
            </div>
            <div>
                <h3>Email Support</h3>
                <p>support@nextfest-app.com</p>
            </div>
        </div>

        <div class="info-card">
            <div class="icon-wrapper">
                <i class="fa-solid fa-location-dot"></i>
            </div>
            <div>
                <h3>Corporate Office</h3>
                <p>102 Innovation Hub, Tech District, NY</p>
            </div>
        </div>

        <div class="info-card">
            <div class="icon-wrapper">
                <i class="fa-solid fa-clock"></i>
            </div>
            <div>
                <h3>Business Hours</h3>
                <p>Mon - Fri: 9:00 AM - 6:00 PM EST</p>
            </div>
        </div>

    </div>

    <!-- Contact Form Handling Interface -->
    <div class="form-card">
        <form action="submitContact.jsp" method="POST">
            
            <div class="form-group">
                <label for="name">Your Name</label>
                <input type="text" id="name" name="name" class="form-control" placeholder="John Doe" required>
            </div>

            <div class="form-group">
                <label for="email">Email Address</label>
                <input type="email" id="email" name="email" class="form-control" placeholder="john@example.com" required>
            </div>

            <div class="form-group">
                <label for="subject">Subject</label>
                <input type="text" id="subject" name="subject" class="form-control" placeholder="Booking Issue / Sponsorship Query" required>
            </div>

            <div class="form-group">
                <label for="message">Message</label>
                <textarea id="message" name="message" class="form-control" placeholder="Type your context rules here..." required></textarea>
            </div>

            <button type="submit" class="submit-button">
                Send Message <i class="fa-solid fa-paper-plane"></i>
            </button>
            
        </form>
    </div>

</div>

</body>
</html>