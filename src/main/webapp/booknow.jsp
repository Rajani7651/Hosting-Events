<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>NextFest | Confirm Ticket Booking</title>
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
            --focus-glow: rgba(244, 63, 94, 0.25);
        }

        body {
            margin: 0;
            padding: 0;
            font-family: 'Plus Jakarta Sans', sans-serif;
            background-color: var(--bg);
            color: var(--text);
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 100vh;
        }

        .booking-card {
            background-color: var(--card-bg);
            width: 100%;
            max-width: 480px;
            padding: 2.5rem;
            border-radius: 24px;
            border: 1px solid var(--border);
            box-shadow: 0 25px 50px -12px rgba(0, 0, 0, 0.5);
        }

        .booking-card h2 {
            font-size: 2rem;
            font-weight: 800;
            margin: 0 0 0.5rem 0;
            letter-spacing: -0.5px;
            text-align: center;
        }

        .booking-card .subtitle {
            color: var(--text-muted);
            font-size: 0.95rem;
            text-align: center;
            margin-bottom: 2rem;
        }

        .event-badge {
            background-color: rgba(244, 63, 94, 0.1);
            border: 1px solid rgba(244, 63, 94, 0.2);
            color: var(--accent);
            padding: 0.75rem 1rem;
            border-radius: 12px;
            font-weight: 700;
            font-size: 1.05rem;
            text-align: center;
            margin-bottom: 2rem;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 0.5rem;
        }

        .form-group {
            margin-bottom: 1.5rem;
        }

        .form-group label {
            display: block;
            font-size: 0.9rem;
            font-weight: 600;
            margin-bottom: 0.5rem;
            color: var(--text);
        }

        .form-group input {
            width: 100%;
            box-sizing: border-box;
            background-color: rgba(11, 15, 23, 0.6);
            border: 1px solid var(--border);
            border-radius: 10px;
            padding: 0.85rem 1rem;
            color: white;
            font-family: inherit;
            font-size: 1rem;
            transition: all 0.2s ease;
        }

        .form-group input:focus {
            outline: none;
            border-color: var(--accent);
            box-shadow: 0 0 0 4px var(--focus-glow);
        }

        .submit-btn {
            width: 100%;
            background-color: var(--accent);
            color: white;
            border: none;
            border-radius: 12px;
            padding: 1rem;
            font-size: 1.1rem;
            font-weight: 700;
            cursor: pointer;
            box-shadow: 0 8px 20px rgba(244, 63, 94, 0.2);
            transition: all 0.2s ease;
            display: flex;
            align-items: center;
            justify-content: center;
            gap: 0.5rem;
            margin-top: 2rem;
        }

        .submit-btn:hover {
            background-color: var(--accent-hover);
            transform: translateY(-2px);
        }

        .cancel-link {
            display: block;
            text-align: center;
            margin-top: 1.25rem;
            color: var(--text-muted);
            text-decoration: none;
            font-size: 0.9rem;
            font-weight: 500;
            transition: color 0.2s ease;
        }

        .cancel-link:hover {
            color: var(--text);
        }
    </style>
</head>
<body>

<%
    // Extract information forwarded from event_details.jsp
    String eventName = request.getParameter("event_name");
    String eventId = request.getParameter("event_id");
    
    if (eventName == null) eventName = "Selected Event";
%>

<div class="booking-card">
    <h2>Confirm Booking</h2>
    <p class="subtitle">Please enter your attendee information below</p>
    
    <div class="event-badge">
        <i class="fa-solid fa-ticket"></i>
        <%= eventName %>
    </div>
    
    <form action="BookingServlet" method="POST">
        <input type="hidden" name="event_id" value="<%= eventId %>">
        
        <div class="form-group">
            <label for="user_name">Full Name</label>
            <input type="text" id="user_name" name="user_name" placeholder="John Doe" required>
        </div>
        
        <div class="form-group">
            <label for="user_email">Email Address</label>
            <input type="email" id="user_email" name="user_email" placeholder="johndoe@example.com" required>
        </div>
        
        <button type="submit" class="submit-btn">
            Confirm and Secure Tickets <i class="fa-solid fa-arrow-right"></i>
        </button>
        
        <a href="index.jsp" class="cancel-link">Cancel and Return</a>
    </form>
</div>

</body>
</html>