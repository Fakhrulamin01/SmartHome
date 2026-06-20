<%-- 
    Document   : createAccount
    Created on : Jul 2, 2024, 4:10:50 PM
    Author     : Fakhrul Amin
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Create Account</title>
    <style>
        body {
            background-color: #f1f1f1; /* Light gray background */
            font-family: Arial, sans-serif;
            display: flex;
            justify-content: center;
            align-items: center;
            height: 100vh;
            position: relative; /* Ensure body is positioned for pseudo-element */
            overflow: hidden; /* Prevent scroll bars from appearing */
        }
        body::before {
            content: "";
            position: absolute;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-image: url('bgTech.jpg'); /* Replace 'background.jpg' with your image path */
            background-size: cover;
            background-position: center;
            opacity: 0.9; /* Adjust opacity as needed */
            z-index: -1; /* Ensure background is behind all content */
        }
        .register-container {
            width: 300px;
            margin-top: 30px;
            padding: 20px;
            background-color: #ffffff; /* White background */
            border: 1px solid #ccc;
            border-radius: 5px;
            box-shadow: rgba(6, 24, 44, 0.4) 0px 0px 0px 2px, rgba(6, 24, 44, 0.65) 0px 4px 6px -1px, rgba(255, 255, 255, 0.08) 0px 1px 0px inset;            position: relative; /* Ensure login container is positioned */
            z-index: 1; /* Ensure login container is above logo */
        }
        @keyframes slide-in-fwd-center {
            0% {
                transform: translateZ(-800px);
                opacity: 0;
            }
            100% {
                transform: translateZ(0);
                opacity: 1;
            }
        }
        .register-container h2 {
            text-align: center;
            color: #10061a; 
        }
        .register-container input {
            width: 100%;
            padding: 10px;
            margin: 10px 0;
            border: 1px solid #ccc;
            border-radius: 5px;
            box-sizing: border-box;
        }
        .register-container button {
            width: 100%;
            padding: 10px;
            background-color: #10061a; 
            color: white;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s ease;
            box-sizing: border-box;
        }
        .register-container button:hover {
            background-color: #0d0514; 
        }
        .company-logo {
            position: absolute;
            top: 200px;
            left: 570px;
            width: 330px; /* Make image width 100% of its container */
            height: auto; /* Maintain aspect ratio */
            z-index: 0; /* Ensure logo is behind login container */
        }
        .message {
            text-align: center;
            color: green;
            margin-bottom: 10px;
        }
        .error {
            text-align: center;
            color: red;
            margin-bottom: 10px;
        }
    </style>
    <% 
        String successMessage = (String) request.getAttribute("successMessage");
        if (successMessage != null) { 
    %>
        <meta http-equiv="refresh" content="3;url=index.jsp">
    <% 
        } 
    %>
</head>
<body>
    <img class="company-logo" src="companylogo.png" alt="Company Logo">
    <div class="register-container">
        <h2>Create Account</h2>
        <%
            String errorMessage = (String) request.getAttribute("errorMessage");
            if (successMessage != null) {
        %>
            <div class="message"><%= successMessage %></div>
        <%
            }
            if (errorMessage != null) {
        %>
            <div class="error"><%= errorMessage %></div>
        <%
            }
        %>
        <form action="registerServlet" method="post">
            <input type="text" name="username" placeholder="Username" required>
            <input type="password" name="password" placeholder="Password" required>
            <input type="email" name="email" placeholder="Email" required>
            <button type="submit">Create Account</button>
        </form>
    </div>
</body>
</html>

