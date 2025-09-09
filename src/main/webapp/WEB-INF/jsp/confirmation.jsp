<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<html>
<head>
    <title>Purchase Confirmed</title>
    <link rel="stylesheet" type="text/css" href="/css/style.css">
</head>
<body>
    <div class="container">
        <h1>Thank You, ${ticket.userName}!</h1>
        <p>Your ticket for the event "<strong>${eventName}</strong>" has been confirmed.</p>
        
        <h3>Your Confirmation Code: ${ticket.confirmationCode}</h3>
        
        <h4>Ticket Holder Details:</h4>
        <p>
            Name: ${ticket.userName}<br>
            Age: ${ticket.userAge}<br>
            Phone: ${ticket.userPhone}<br>
            Purchase Date: ${ticket.purchaseDate}
        </p>

        <br/>
        <a href="/">Return to Home Page</a>
    </div>
</body>
</html>