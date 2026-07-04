<%@ page contentType="text/html;charset=UTF-8" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>BookMyShow | Create Event</title>
    <style>
        :root {
            --bg: #0f172a;
            --card-bg: #1e293b;
            --accent: #dc2626;
            --text: #f8fafc;
        }
        body {
            font-family: 'Segoe UI', system-ui, sans-serif;
            background-color: var(--bg);
            color: var(--text);
            margin: 0;
            padding: 2rem 0;
        }
        form {
            background-color: var(--card-bg);
            max-width: 600px;
            margin: 0 auto;
            padding: 2.5rem;
            border-radius: 16px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.4);
            border: 1px solid #233147;
        }
        h2 { margin: 0 0 1.5rem 0; font-size: 1.8rem; border-bottom: 2px solid var(--accent); padding-bottom: 10px;}
        label { display: block; margin-top: 1.2rem; margin-bottom: 6px; font-weight: 600; color: #94a3b8; }
        
        input[type="text"], textarea, select, input[type="datetime-local"], input[type="file"] {
            width: 100%;
            padding: 12px;
            background: #0f172a;
            border: 1px solid #334155;
            border-radius: 8px;
            color: white;
            font-size: 1rem;
            box-sizing: border-box;
        }
        textarea { height: 120px; resize: none; }
        button {
            background-color: var(--accent);
            color: white;
            padding: 14px;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            font-size: 1rem;
            font-weight: 600;
            margin-top: 2rem;
            width: 100%;
            transition: background 0.2s;
        }
        button:hover { background-color: #b91c1c; }
    </style>
</head>
<body>
    <form action="PostEventServlet" method="post" enctype="multipart/form-data">
        <h2>Host a New Event</h2>
        
        <label for="event_name">Event Title</label>
        <input type="text" id="event_name" name="event_name" required>

        <label for="description">Event Description</label>
        <textarea id="description" name="description" required></textarea>

        <label for="date_time">Schedule Date & Time</label>
        <input type="datetime-local" id="date_time" name="date_time" required>

        <label for="location">Venue Location</label>
        <input type="text" id="location" name="location" required>

        <label for="category_id">Category</label>
        <select id="category_id" name="category_id" required>
            <option value="">Select Category</option>
            <option value="1">Party</option>
            <option value="2">Comedy Shows</option>
            <option value="3">Music Shows</option>
            <option value="4">Business</option>
            <option value="5">Dance</option>
            <option value="6">Screening</option>
            <option value="7">Competition</option>
        </select>

        <label for="event_image">Banner Image</label>
        <input type="file" id="event_image" name="event_image" accept="image/*" required>

        <button type="submit">Publish Event</button>
    </form>
</body>
</html>