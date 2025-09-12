<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<html>
<head>
    <title>Login</title>
    <link rel="stylesheet" type="text/css" href="/css/style.css">
</head>
<body>
    <div class="container">
        <h1>Login</h1>
        <c:if test="${param.error != null}">
            <p style="color: red;">Invalid username or password.</p>
        </c:if>
        <c:if test="${param.success != null}">
            <p style="color: green;">Registration successful! Please log in.</p>
        </c:if>
        <form action="/login" method="post">
            <input type="hidden" name="${_csrf.parameterName}" value="${_csrf.token}"/>
            <div>
                <label for="username">Username:</label><br>
                <input type="text" id="username" name="username" required style="width: 95%; padding: 8px;">
            </div>
            <br>
            <div>
                <label for="password">Password:</label><br>
                <input type="password" id="password" name="password" required style="width: 95%; padding: 8px;">
            </div>
            <br>
            <button type="submit" class="purchase-button">Login</button>
        </form>
         <br/>
         <p>Don't have an account? <a href="/register">Register here</a></p>
    </div>
</body>
</html>