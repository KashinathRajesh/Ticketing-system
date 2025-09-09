<%-- Location: src/main/webapp/WEB-INF/jsp/details.jsp --%>
<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<html>
<head>
    <title>Event Details</title>
    <link rel="stylesheet" type="text/css" href="/css/style.css">
</head>
<body>
    <div class="container">
        <h1>${event.name}</h1>
        <p>${event.description}</p>
        <p><strong>Date:</strong> ${event.event_date}</p>
        <p><strong>Price:</strong> ¥${event.price}</p>

        <hr>

        <form action="/event/purchase/${event.id}" method="post">
            <h3>Enter Your Details to Purchase</h3>
            
            <div>
                <label for="name">Full Name:</label><br>
                <input type="text" id="name" name="userName" required style="width: 95%; padding: 8px;">
            </div>
            <br>
            <div>
                <label for="age">Age:</label><br>
                <input type="number" id="age" name="userAge" required style="width: 95%; padding: 8px;">
            </div>
            <br>
            <div>
                <label for="phone">Phone Number:</label><br>
                <input type="tel" id="phone" name="userPhone" required style="width: 95%; padding: 8px;">
            </div>
            <br>
            
            <button type="submit" class="purchase-button">Purchase Ticket</button>
        </form>
        <br>
        <a href="/">Back to all events</a>
    </div>
</body>
</html>