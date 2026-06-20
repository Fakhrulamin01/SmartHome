<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.Au.Automation" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>TECH-SECURITE Automation</title>
    <link rel="stylesheet" href="styles.css">
    <style>
           /* CSS for fade-in animation */
        @keyframes fadeIn {
          from {
            opacity: 0;
          }
          to {
            opacity: 1;
          }
        }

        /* CSS for fade-out animation */
        @keyframes fadeOut {
          from {
            opacity: 1;
          }
          to {
            opacity: 0;
          }
        }
        /* Popup form styling */
        .popup-form-auto {
            display: none;
            position: fixed;
            top: 50%;
            left: 50%;
            transform: translate(-50%, -50%);
            width: 800px; /* Adjust width as needed */
            height: 600px; /* Adjust height as needed */
            padding: 20px;
            background-color: #fff;
            box-shadow: 0 0 15px rgba(0, 0, 0, 0.2);
            border-radius: 10px; /* Rounded corners */
            z-index: 1000;
            overflow-y: auto; /* Make the form scrollable vertically */
            animation: fadeIn 0.3s ease-out forwards; /* Apply fade-in animation */
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif/* Apply fade-in animation */

        }
        .popup-form-auto.show {
            display: block;
          }

          .popup-form-auto.hide {
            animation: fadeOut 0.3s ease-in forwards; /* Apply fade-out animation */
          }

        .popup-form-auto .close-btn {
            float: right;
            cursor: pointer;
            font-size: 1.5em; /* Larger close button */
            color: #333;
            border: none;
            background: none;
            transition: color 0.3s;
        }
        .popup-form-auto .close-btn:hover {
            color: #ff0000; /* Change color on hover */
          }

        /* Overlay styling */
        .overlay {
            display: none;
            position: fixed;
            top: 0;
            left: 0;
            width: 100%;
            height: 100%;
            background-color: rgba(0, 0, 0, 0.5);
            z-index: 999;
        }

        .overlay.show {
            display: block;
        }

        /* Additional styling for form */
        .popup-form-auto form {
            display: flex;
            flex-direction: column;
        }

        .popup-form-auto form label {
            margin-top: 20px;
            font-size: 1.2em;
            color: #333;
            font-weight: bold;
        }

        .popup-form-auto form input,
        .popup-form-auto form select {
          margin-top: 10px;
          padding: 15px;
          font-size: 1em; /* Larger font size */
          border: 1px solid #ddd;
          border-radius: 5px;
          background-color: #f9f9f9;
          transition: border-color 0.3s, box-shadow 0.3s;
        }
        .popup-form-auto form input:focus,
        .popup-form-auto form select:focus {
          border-color: #007bff; /* Change border color on focus */
          box-shadow: 0 0 5px rgba(0, 123, 255, 0.5);
          outline: none;
        }

        .popup-form-auto form button {
            margin-top: 20px;
            padding: 15px;
            font-size: 1.1em;
            color: #fff;
            background-color: #0f043b;
            border: none;
            border-radius: 5px;
            cursor: pointer;
            transition: background-color 0.3s, transform 0.3s;
        }
        .popup-form-auto form button:hover {
            background-color: #0056b3; /* Darker blue on hover */
            transform: translateY(-2px); /* Slight lift on hover */
          }

        .automation-list {
            background: #fff;
            padding: 20px;
            border-radius: 8px;
            box-shadow: rgba(0, 0, 0, 0.4) 0px 2px 4px, rgba(0, 0, 0, 0.3) 0px 7px 13px -3px, rgba(0, 0, 0, 0.2) 0px -3px 0px inset;
            margin-bottom: 20px;
        }
        .automation-list-button{
            margin-right: 5px;
            padding: 5px 15px;
            font-size: 15px;
            height: 45px;
            cursor: pointer;
            border: none;
            border-radius: 4px;
            background-color: #0f043b;
            color: #fff;
            margin-top: 0;
            width: auto;
            white-space: nowrap;
        }
        table {
            width: 100%;
            border-collapse: collapse;
            margin: 20px 0;
            box-shadow: 0 2px 5px rgba(0, 0, 0, 0.1);
        }

        th, td {
            padding: 12px;
            text-align: left;
            border-bottom: 1px solid #ddd;
        }

        th {
            background-color: #343a40;
            color: #fff;
        }

        tr:hover {
            background-color: #f1f1f1;
        }
        .switch {
            position: relative;
            display: inline-block;
            width: 60px;
            height: 34px;
        }

        .switch input {
            opacity: 0;
            width: 0;
            height: 0;
        }

        .slider {
            position: absolute;
            cursor: pointer;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            background-color: #ccc;
            transition: .4s;
            border-radius: 34px;
        }

        .slider:before {
            position: absolute;
            content: "";
            height: 26px;
            width: 26px;
            left: 4px;
            bottom: 4px;
            background-color: white;
            transition: .4s;
            border-radius: 50%;
        }

        input:checked + .slider {
            background-color: #2196F3;
        }

        input:checked + .slider:before {
            transform: translateX(26px);
        }
    </style>
 <body>
    <div class="container">
        <header>
            <img src="logoCircle.png" alt="Logo" class="logo">
            <h1>Automation</h1>
            <nav>
                <a href="dashboard.jsp">Home</a>
                <a href="devices.jsp">Devices</a>
                <a href="schedules.jsp">Schedules</a>
                <a href="energy.jsp">Energy</a>
                <a href="automation.jsp">Automation</a>
                <a href="index.jsp">Logout</a>
            </nav>
        </header>
        <main>
            <section class="automation-list">
                <h2>Automation Rules</h2>
                <button class="automation-list-button" onclick="togglePopup()">Manage Automation</button>

                <table>
                    <tr>
                        <th>Automation Name</th>
                        <th>Trigger</th>
                        <th>Device</th>
                        <th>Action</th>
                        <th>Date</th>
                        <th>Interval</th>
                        <th>Time</th>
                        <th>Active</th>
                    </tr>
                    <%
                        List<Automation> automations = (List<Automation>) request.getAttribute("automations");
                        if (automations != null) {
                            for (Automation automation : automations) {
                    %>
                    <tr id="row<%= automation.getId() %>">
                        <td><%= automation.getAutomationName() %></td>
                        <td><%= automation.getTrigger() %></td>
                        <td><%= automation.getDevice() %></td>
                        <td><%= automation.getAction() %></td>
                        <td><%= automation.getDate() %></td>
                        <td><%= automation.getInterval() %></td>
                        <td><%= automation.getTime() %></td>
                        <td>
                            <label class="switch">
                                <input type="checkbox">
                                <span class="slider"></span>
                            </label>
                        </td>
                    </tr>
                    <%
                            }
                        }
                    %>
                </table>
            </section>
        </main>
        <div id="overlay" class="overlay"></div>
        <div class="popup-form-auto">
            <span class="close-btn" onclick="togglePopup()">&times;</span>
            <h3>Manage Automation</h3>
            <form action="AutomationServlet" method="post">
                <label for="automation-name">Automation Name:</label>
                <input type="text" id="automation-name" name="automation-name" required>
                
                <label for="trigger">When this happens:</label>
                <select id="trigger" name="trigger" onchange="updateFormFields()">
                    <option value="date-arrive">Date Arrive</option>
                    <option value="everytime-period">Every Time Period</option>
                </select>
                
                <div id="form-container"></div>
                
                <button type="submit">Save Automation</button>
            </form>
        </div>
    </div>
    <script>
        function togglePopup() {
            document.querySelector('.popup-form-auto').classList.toggle('show');
            document.getElementById('overlay').classList.toggle('show');
        }

        function updateFormFields() {
            const triggerSelect = document.getElementById('trigger');
            const formContainer = document.getElementById('form-container');
            formContainer.innerHTML = '';

            const deviceSelect = `
                <br><label for="device">Device:</label><br>
                <select id="device" name="device">
                    <option value="HomeGenie - Smart Vacuum">HomeGenie - Smart Vacuum</option>
                    <option value="CozyNest - Smart Heater">CozyNest - Smart Heater</option>
                    <option value="SafeNest - Vigil Camera">SafeNest - Vigil Camera</option>
                    <option value="BrightSafe - LightBeam">BrightSafe - LightBeam</option>
                    <option value="CoolBreeze - Smart Fan">CoolBreeze - Smart Fan</option>
                    <option value="JavaTech - Coffee Maker">JavaTech - Coffee Maker</option>
                    <option value="FreshAir - Air Purifier">FreshAir - Air Purifier</option>
                    <option value="AquaSmart - Sprinkler">AquaSmart - Sprinkler</option>
                    <option value="SoundWave - Smart Speaker">SoundWave - Smart Speaker</option>
                    <option value="SafeHome - Smart Lock">SafeHome - Smart Lock</option>
                </select>`;

            const actionSelect = `
                <br><label for="action">Do this:</label>
                <br><select id="action" name="action">
                    <option value="On">On</option>
                    <option value="Off">Off</option>
                    <option value="Restart">Restart</option>
                </select>`;

            if (triggerSelect.value === 'date-arrive') {
                const datePicker = `
                    <br><label for="date">Choose Date:</label><br>
                    <input type="date" id="date" name="date" required>`;
                formContainer.innerHTML = deviceSelect + actionSelect + datePicker;
            } else if (triggerSelect.value === 'everytime-period') {
                const intervalSelect = `
                    <br><label for="interval">Interval:</label><br>
                    <select id="interval" name="interval">
                        <option value="Daily">Daily</option>
                        <option value="Weekly">Weekly</option>
                        <option value="Monthly">Monthly</option>
                    </select>`;
                const timePicker = `
                    <br><label for="time">Choose Time:</label><br>
                    <input type="time" id="time" name="time" required>`;
                formContainer.innerHTML = deviceSelect + actionSelect + intervalSelect + timePicker;
            }
        }
    </script>
</body>
</html>