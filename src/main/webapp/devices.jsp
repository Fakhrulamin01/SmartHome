<%@page contentType="text/html" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>TECH-SECURITE Devices</title>
    <link rel="stylesheet" href="styles.css">
    <style>
        .device-image {
            width: 200px;
            height: 200px;
            object-fit: cover;
        }
    </style>
</head>
<body>
    <div class="container">
        <header>
            <img src="logoCircle.png" alt="Logo" class="logo">
            <h1>Devices</h1>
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
            <section class="device-list">
                <h2>All Devices</h2>
                <div class="device" id="device-template" style="display: none;">
                    <h3 class="device-name"></h3>
                    <img class="device-image" src="" alt="Device Image">
                    <div class="control">
                        <button class="control-button" style="background-color: red;">Off</button>
                    </div>
                </div>
                <div id="devices-container"></div>
            </section>
            <section class="add-device">
                <button id="open-popup" class="submit-button">Add Device</button>
            </section>
        </main>
    </div>

    <div id="popup" class="popup">
        <div class="popup-overlay"></div>
        <div class="popup-content">
            <span class="close">&times;</span>
            <h2>Add New Device</h2>
            <form id="add-device-form" action="addDevice" method="post">
                <div class="input-group">
                    <label for="device-brand">Brand and Product</label>
                    <select id="device-brand" name="brand" required>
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
                    </select>
                </div>
                <div class="input-group">
                    <label for="product-key">Product Key</label>
                    <input type="text" id="product-key" name="productKey" required>
                </div>
                <button type="submit" class="submit-button">Add Device</button>
            </form>
            <div id="error-message" style="color: red; display: none;">Invalid Product Key</div>
        </div>
    </div>

    <script>
        const brandImages = {
            "HomeGenie - Smart Vacuum": "images/brandA1.jpg",
            "CozyNest - Smart Heater": "images/brandA2.jpg",
            "SafeNest - Vigil Camera": "images/brandB1.jpg",
            "BrightSafe - LightBeam": "images/brandB2.jpg",
            "CoolBreeze - Smart Fan": "images/brandC1.jpg",
            "JavaTech - Coffee Maker": "images/brandC2.jpg",
            "FreshAir - Air Purifier": "images/brandD1.png",
            "AquaSmart - Sprinkler": "images/brandD2.jpg",
            "SoundWave - Smart Speaker": "images/brandE1.jpeg",
            "SafeHome - Smart Lock": "images/brandE2.jpg"
        };

        window.addEventListener('load', () => {
            fetch('DeviceServlet')
                .then(response => response.json())
                .then(devices => {
                    const devicesContainer = document.getElementById('devices-container');
                    devices.forEach(device => {
                        const newDevice = document.getElementById('device-template').cloneNode(true);
                        newDevice.style.display = 'flex';
                        newDevice.querySelector('.device-name').textContent = device.brand;
                        newDevice.querySelector('.device-image').src = brandImages[device.brand];
                        const controlButton = newDevice.querySelector('.control-button');
                        controlButton.textContent = device.state;
                        controlButton.style.backgroundColor = device.state === 'Off' ? 'red' : 'green';

                        controlButton.addEventListener('click', function() {
                            const newState = this.textContent === 'Off' ? 'On' : 'Off';
                            this.textContent = newState;
                            this.style.backgroundColor = newState === 'Off' ? 'red' : 'green';

                            // Update state in the database
                            fetch('DeviceServlet', {
                                method: 'POST',
                                headers: { 'Content-Type': 'application/x-www-form-urlencoded' },
                                body: `action=updateState&deviceId=${device.id}&state=${newState}`
                            }).then(response => response.json())
                              .then(data => {
                                  if (data.status !== 'success') {
                                      alert('Failed to update device state');
                                  }
                              });
                        });

                        devicesContainer.appendChild(newDevice);
                    });
                });
        });

        const openPopup = document.getElementById('open-popup');
        const popup = document.getElementById('popup');
        const closePopup = document.querySelector('.close');
        const errorMessage = document.getElementById('error-message');

        openPopup.addEventListener('click', () => {
            popup.style.display = 'block';
            errorMessage.style.display = 'none';
        });

        closePopup.addEventListener('click', () => {
            popup.style.display = 'none';
        });

        window.addEventListener('click', (event) => {
            if (event.target === document.querySelector('.popup-overlay')) {
                popup.style.display = 'none';
            }
        });

        document.getElementById('add-device-form').addEventListener('submit', function(event) {
            const productKey = document.getElementById('product-key').value;
            const validProductKeys = [
                "AA100001", "AA100002", "AA100003", "AA100004", "AA100005",
                "AA100006", "AA100007", "AA100008", "AA100009", "AA100010"
            ];
            if (!validProductKeys.includes(productKey)) {
                event.preventDefault();
                errorMessage.style.display = 'block';
            }
        });
    </script>

</body>
</html>
