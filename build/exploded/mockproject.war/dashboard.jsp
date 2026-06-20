<%-- 
    Document   : dashboard
    Created on : Jul 3, 2024, 3:21:42 PM
    Author     : Fakhrul Amin
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>TECH-SECURITE Dashboard</title>
    <link rel="stylesheet" href="styles.css">
</head>
<body>
    <div class="container">
        <header>
            <img src="logoCircle.png" alt="Logo" class="logo">
            <h1>Dashboard</h1>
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
            <section class="overview">
                <h2>Overview</h2>
                <div class="cards">
                    <div class="card">
                        <h3>Devices Online</h3>
                        <p id="devices-online">0</p>
                    </div>

                    <div class="card">
                        <h3>Energy Consumption</h3>
                        <p>120 kWh</p>
                    </div>
                    <div class="card">
                        <h3>Active Schedules</h3>
                        <p>5</p>
                    </div>
                </div>
            </section>
        </main>
    </div>
    <script>
    function updateDashboard() {
        fetch('DeviceServlet?action=countOnline')
            .then(response => response.json())
            .then(data => {
                const onlineDevices = data.onlineCount;
                document.getElementById('devices-online').textContent = onlineDevices;
                localStorage.setItem('onlineDevices', onlineDevices);
            })
            .catch(error => {
                console.error('Error updating dashboard:', error);
            });
    }

    document.addEventListener('DOMContentLoaded', () => {
        const savedOnlineDevices = localStorage.getItem('onlineDevices');
        if (savedOnlineDevices) {
            document.getElementById('devices-online').textContent = savedOnlineDevices;
        } else {
            updateDashboard();
        }
    });
    </script>

</body>
</html>