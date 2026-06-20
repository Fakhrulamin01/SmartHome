<%-- 
    Document   : index
    Created on : Jul 2, 2024, 4:08:33 PM
    Author     : Fakhrul Amin
--%>

<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Login</title>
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
        .login-container {
            width: 300px;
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
        .login-container h2 {
            text-align: center;
            color: #10061a; 
        }
        .login-container input {
            width: 100%;
            padding: 10px;
            margin: 10px 0;
            border: 1px solid #ccc;
            border-radius: 5px;
            box-sizing: border-box;
        }
        .login-container button {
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
        .login-container button:hover {
            background-color: #0d0514; 
        }
        .register-link {
            text-align: center;
            display: block;
            margin-top: 20px;
            color: #757575; /* Gray color for normal text */
            text-decoration: none;
            transition: color 0.3s ease;
        }
        .register-link:hover {
            color: #212121; /* Dark gray on hover */
        }
        .company-logo {
            position: absolute;
            top: 200px;
            left: 570px;
            width: 330px; /* Make image width 100% of its container */
            height: auto; /* Maintain aspect ratio */
            z-index: 0; /* Ensure logo is behind login container */
        }
    </style>
</head>
<body>
    <img class="company-logo" src="companylogo.png" alt="Company Logo">
    <div class="login-container">
        <h2>Login</h2>
        <form action="loginServlet" method="post">
            <input type="text" name="username" placeholder="Username" required>
            <input type="password" name="password" placeholder="Password" required>
            <button type="submit">Login</button>
        </form>
        <a class="register-link" href="createAccount.jsp">Don't have an account? Sign Up</a>
    </div>
</body>
</html>
