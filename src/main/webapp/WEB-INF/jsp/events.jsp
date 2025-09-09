<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<html>
<head>
    <title>Stadium City Events</title>
    <link rel="stylesheet" type="text/css" href="/css/style.css">
</head>
<body>
    <div class="container">
        <h1>Upcoming Events</h1>

        <form action="/search" method="get" style="margin-bottom: 20px;">
            <input type="text" name="keyword" value="${keyword}" placeholder="Search for events..." style="width: 80%; padding: 8px;">
            <button type="submit" class="purchase-button" style="padding: 8px;">Search</button>
        </form>
        <hr>

        <c:forEach var="event" items="${events}">
            <div class="event-item">
                <h2><a href="/event/${event.id}">${event.name}</a></h2>
                <p>${event.description}</p>
                <p><strong>Date:</strong> ${event.event_date} | <strong>Price:</strong> ¥${event.price}</p>
            </div>
        </c:forEach>
    </div>
</body>
</html>