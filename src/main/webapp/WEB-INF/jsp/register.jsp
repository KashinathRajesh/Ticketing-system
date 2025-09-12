<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ taglib uri="jakarta.tags.core" prefix="c" %>
<html>
<head>
    <title>Register</title>
    <link rel="stylesheet" type="text/css" href="/css/style.css">
</head>
<body>
    <div class="container">
        <h1>Create an Account</h1>

        <%-- This block will display an error message from the server if passwords don't match --%>
        <c:if test="${not empty error}">
            <p style="color: red;">${error}</p>
        </c:if>

        <form action="/register" method="post" id="registrationForm">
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
            <%-- NEW FIELD --%>
            <div>
                <label for="confirmPassword">Confirm Password:</label><br>
                <input type="password" id="confirmPassword" name="confirmPassword" required style="width: 95%; padding: 8px;">
            </div>
            <br>
            <button type="submit" class="purchase-button">Register</button>
        </form>
    </div>

    <%-- NEW JAVASCRIPT VALIDATION --%>
    <script>
        document.getElementById('registrationForm').addEventListener('submit', function(event) {
            var password = document.getElementById('password').value;
            var confirmPassword = document.getElementById('confirmPassword').value;

            if (password !== confirmPassword) {
                alert('Passwords do not match!');
                event.preventDefault(); 
            }
        });
    </script>

</body>
</html>