<%-- 
    Document   : energy
    Created on : Jul 3, 2024, 3:43:10 PM
    Author     : Fakhrul Amin
--%>

<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>TECH-SECURITE Energy Consumption</title>
    <link rel="stylesheet" href="styles.css">
    <script src="https://cdn.jsdelivr.net/npm/chart.js"></script>

</head>
<body>
    <div class="container">
        <header>
            <img src="logoCircle.png" alt="Logo" class="logo">
            <h1>Energy </h1>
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
            <section class="energy-tracking">
                <h2>Energy Usage</h2>
                <div class="charts">
                    <!-- Placeholder for charts -->
                    <div class="chart">
                        <canvas id="dailyUsageChart"></canvas>
                    </div>
                    <div class="chart">
                        <canvas id="monthlyUsageChart"></canvas>
                    </div>
                </div>
            </section>
        </main>
    </div>
    
    
    <script>
        // Function to fetch data from servlets
        async function fetchData(url) {
            try {
                const response = await fetch(url);
                if (!response.ok) {
                    throw new Error('Network response was not ok');
                }
                return response.json();
            } catch (error) {
                console.error('Error fetching data:', error);
            }
        }

        // Render daily usage chart
        async function renderDailyUsageChart() {
         const data = await fetchData('DailyUsageServlet'); // Replace with your servlet URL
         const ctx = document.getElementById('dailyUsageChart').getContext('2d');
             new Chart(ctx, {
        type: 'line',
        data: {
            labels: data.dates.map(date => date.slice(-2)), // Extract last two characters (day part)
            datasets: [{
                label: 'Daily Usage (kWh)',
                data: data.values,
                borderColor: 'rgba(75, 192, 192, 1)',
                backgroundColor: 'rgba(75, 192, 192, 0.2)',
            }]
        },
        options: {
            responsive: true,
            scales: {
                x: {
                    beginAtZero: true
                },
                y: {
                    beginAtZero: true
                }
            }
        }
    });
}

        // Render monthly usage chart
        async function renderMonthlyUsageChart() {
            const data = await fetchData('MonthlyUsageServlet'); // Replace with your servlet URL
            const ctx = document.getElementById('monthlyUsageChart').getContext('2d');
            new Chart(ctx, {
                type: 'bar',
                data: {
                    labels: generateLabels(data.values.length), // Example method to generate labels based on data length
                    datasets: [{
                        label: 'Monthly Usage (kWh)',
                        data: data.values,
                        borderColor: 'rgba(90, 79, 207)',
                        backgroundColor: 'rgba(90, 79, 207)',
                    }]
                },
                options: {
                    responsive: true,
                    scales: {
                        x: {
                            beginAtZero: true
                        },
                        y: {
                            beginAtZero: true
                        }
                    }
                }
            });
        }

        // Call functions to render charts when page loads
        window.onload = function() {
            renderDailyUsageChart();
            renderMonthlyUsageChart();
        };

        // Example method to generate labels (customize as per your data)
        function generateLabels(length) {
            const labels = [];
            for (let i = 1; i <= length; i++) {
                labels.push('Month ' + i);
            }
            return labels;
        }
    </script>
</body>
</html>
