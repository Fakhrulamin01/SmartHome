<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<%@ page import="java.util.List" %>
<%@ page import="com.SCpackage.Schedule" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>TECH-SECURITE Schedules</title>
    <link rel="stylesheet" href="styles.css">
    <style>
        /* Your existing CSS styles */
        .horizontal-form {
            display: flex;
            flex-wrap: wrap;
            gap: 10px;
            align-items: center;
        }
        .horizontal-form .form-group {
            display: flex;
            flex-direction: column;
            margin-right: 15px;
        }
        .horizontal-form .form-group label {
            margin-bottom: 5px;
        }
        .horizontal-form .form-group input {
            padding: 5px;
            font-size: 15px;
            height: 35px;
        }
        .horizontal-form button {
            align-self: flex-start;
            padding: 5px 10px;
            font-size: 15px;
            height: 35px;
            cursor: pointer;
            margin-top: 30px;
            width: 100px;
            border: none;
            border-radius: 4px;
            background-color: #0f043b;
            color: #fff;
        }
        .horizontal-form button:hover {
            background-color: #005f99;
        }
        .schedule-table {
            width: 100%;
            border-collapse: collapse;
            margin-top: 20px;
        }
        .schedule-table th, .schedule-table td {
            border: 1px solid #ddd;
            padding: 8px;
            text-align: center;
        }
        .schedule-table th {
            background-color: #f2f2f2;
        }
        .schedule-table td button {
            margin-right: 5px;
            padding: 5px 10px;
            font-size: 14px;
            cursor: pointer;
            width: auto;
            min-width: 80px;
            border: none;
            border-radius: 4px;
            background-color: #0f043b;
            color: #fff;
        }
        .schedule-table td button:last-child {
            margin-right: 0;
        }
        .schedule-table td button:hover {
            background-color: #005f99;
        }
    </style>
</head>
<body>
    <div class="container">
        <header>
            <img src="logoCircle.png" alt="Logo" class="logo">
            <h1>Schedules</h1>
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
            <section class="schedule-list">
                <h2>Manage Schedules</h2>
                <form id="scheduleForm" class="horizontal-form" action="ScheduleServlet" method="post">
                    <div class="form-group">
                        <label for="routine">Routine:</label>
                        <input type="text" id="routine" name="routine">
                    </div>
                    <div class="form-group">
                        <label for="time">Time:</label>
                        <input type="time" id="time" name="time">
                    </div>
                    <div class="form-group">
                        <label for="activity1">Activity 1:</label>
                        <input type="text" id="activity1" name="activity1">
                    </div>
                    <div class="form-group">
                        <label for="activity2">Activity 2:</label>
                        <input type="text" id="activity2" name="activity2">
                    </div>
                    <div class="form-group">
                        <label for="activity3">Activity 3:</label>
                        <input type="text" id="activity3" name="activity3">
                    </div>
                    <div class="form-group">
                        <input type="hidden" name="action" value="add">
                        <button type="submit">Add</button>
                    </div>
                </form>

                <table class="schedule-table" id="scheduleTable">
                    <thead>
                        <tr>
                            <th>Routine</th>
                            <th>Time</th>
                            <th>Activity 1</th>
                            <th>Activity 2</th>
                            <th>Activity 3</th>
                            <th>Actions</th>
                        </tr>
                    </thead>
                    <tbody>
        <% List<Schedule> schedules = (List<Schedule>) request.getAttribute("schedules");
        if (schedules != null) {
            for (Schedule schedule : schedules) {
        %>
        <tr id="row<%= schedule.getId() %>">
            <td><%= schedule.getRoutine() %></td>
            <td><%= schedule.getTime() %></td>
            <td><%= schedule.getActivity1() %></td>
            <td><%= schedule.getActivity2() %></td>
            <td><%= schedule.getActivity3() %></td>
            <td>
                <button type="button" onclick="editSchedule(<%= schedule.getId() %>);">Edit</button>
                <form id="editForm<%= schedule.getId() %>" action="ScheduleServlet" method="post" style="display: none;">
                    <input type="hidden" name="id" value="<%= schedule.getId() %>">
                    <input type="text" name="routine" value="<%= schedule.getRoutine() %>">
                    <input type="time" name="time" value="<%= schedule.getTime() %>">
                    <input type="text" name="activity1" value="<%= schedule.getActivity1() %>">
                    <input type="text" name="activity2" value="<%= schedule.getActivity2() %>">
                    <input type="text" name="activity3" value="<%= schedule.getActivity3() %>">
                    <input type="hidden" name="action" value="edit">
                    <button type="submit">Save</button>
                    <button type="button" onclick="cancelEdit(<%= schedule.getId() %>);">Cancel</button>
                </form>
                <form action="ScheduleServlet" method="post" style="display: inline;">
                    <input type="hidden" name="id" value="<%= schedule.getId() %>">
                    <input type="hidden" name="action" value="delete">
                    <button type="submit">Delete</button>
                </form>
            </td>
        </tr>
        <% }
        } %>
    </tbody>
</table>

<script>
function editSchedule(id) {
    document.getElementById('row' + id).querySelector('button').style.display = 'none';
    document.getElementById('editForm' + id).style.display = 'table-row';
}

function cancelEdit(id) {
    document.getElementById('row' + id).querySelector('button').style.display = 'inline-block';
    document.getElementById('editForm' + id).style.display = 'none';
}
</script>
            </section>
        </main>
    </div>
</body>
</html>