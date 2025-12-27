<!DOCTYPE html>
<html lang="en">
    <head>
        <meta charset="utf-8">
        <meta name="viewport" content="width=device-width,initial-scale=1.0">
        <title>Admin Dashboard</title>

        <!-- Montserrat Font -->
        <link href="https://fonts.googleapis.com/css2?family=Montserrat:wght@100;200;300;400;500;600;700;800;900&display=swap" rel="stylesheet">

        <!-- Material Icons -->
        <link href="https://fonts.googleapis.com/icon?family=Material+Icons+Outlined" rel="stylesheet">

        <!-- Custom CSS -->
        <style>
            body {
                margin: 0;
                padding: 0;
                box-sizing: border-box;
                background-color: #e6e8ed;
                color: #666666;
                font-family: "Montserrat", sans-serif;
            }

            .material-icons-outlined {
                vertical-align: middle;
                line-height: 1px;
            }

            .text-primary {
                color: #666666;
            }

            .text-blue {
                color: #246dec;
            }

            .text-red {
                color: #cc3c43;
            }

            .text-green {
                color: #367952;
            }

            .text-orange {
                color: #f5b74f;
            }

            .font-weight-bold {
                font-weight: 600;
            }

            .grid-container {
                display: grid;
                grid-template-columns: 260px 1fr 1fr 1fr;
                grid-template-rows: 0.2fr 3fr;
                grid-template-areas:
                    "sidebar header header header"
                    "sidebar main main main";
                height: 100vh;
            }

            /* Header */
            .header {
                grid-area: header;
                height: 70px;
                background-color: darkcyan;
                display: flex;
                align-items: center;
                justify-content: space-between;
                padding: 0 30px 0 30px;
                box-shadow: 0 6px 7px -4px rgba(0, 0, 0, 0.2);
                color: black;
            }

            .menu-icon {
                display: none;
            }

            /* Sidebar */
            #sidebar {
                grid-area: sidebar;
                height: 100%;
                background-color: #21232d;
                color: #9799ab;
                overflow-y: auto;
                transition: all 0.5s;
                -webkit-transition: all 0.5s;
            }

            .sidebar-title {
                display: flex;
                justify-content: space-between;
                align-items: center;
                padding: 20px 20px 20px 20px;
                margin-bottom: 30px;
            }

            .sidebar-title > span {
                display: none;
            }

            .sidebar-brand {
                margin-top: 15px;
                font-size: 20px;
                font-weight: 700;
            }

            .sidebar-list {
                padding: 0;
                margin-top: 15px;
                list-style-type: none;
            }

            .sidebar-list-item {
                padding: 20px 20px 20px 20px;
            }

            .sidebar-list-item:hover {
                background-color: rgba(255, 255, 255, 0.2);
                cursor: pointer;
            }

            .sidebar-list-item > a {
                text-decoration: none;
                color: #9799ab;
            }

            .sidebar-responsive {
                display: inline !important;
                position: absolute;
                z-index: 12 !important;
            }

            /* Main */
            .main-container {
                grid-area: main;
                overflow-y: auto;
                padding: 20px 20px;
            }

            .main-title {
                display: flex;
                justify-content: space-between;
            }

            .main-title > p {
                font-size: 20px;
            }

            .main-cards {
                display: grid;
                grid-template-columns: 1fr 1fr 1fr 1fr;
                gap: 20px;
                margin: 20px 0;
            }

            .card {
                display: flex;
                flex-direction: column;
                justify-content: space-around;
                padding: 25px;
                background-color: #ffffff;
                box-sizing: border-box;
                border: 1px solid #d2d2d3;
                border-radius: 5px;
                box-shadow: 0 6px 7px -4px rgba(0, 0, 0, 0.2);
            }

            .card:first-child {
                border-left: 7px solid #246dec;
            }

            .card:nth-child(2) {
                border-left: 7px solid #f5b74f;
            }

            .card:nth-child(3) {
                border-left: 7px solid #367952;
            }

            .card:nth-child(4) {
                border-left: 7px solid #cc3c43;
            }

            .card > span {
                font-size: 20px;
                font-weight: 600;
            }

            .card-inner {
                display: flex;
                align-items: center;
                justify-content: space-between;
            }

            .card-inner > p {
                font-size: 18px;
            }

            .card-inner > span {
                font-size: 35px;
            }

            .charts {
                display: grid;
                grid-template-columns: 1fr 1fr;
                gap: 20px;
            }

            .charts-card {
                background-color: #ffffff;
                margin-bottom: 20px;
                padding: 25px;
                box-sizing: border-box;
                -webkit-column-break-inside: avoid;
                border: 1px solid #d2d2d3;
                border-radius: 5px;
                box-shadow: 0 6px 7px -4px rgba(0, 0, 0, 0.2);
            }

            .chart-title {
                display: flex;
                align-items: center;
                justify-content: center;
                font-size: 22px;
                font-weight: 600;
            }

            /* Scrollbars */
            ::-webkit-scrollbar {
                width: 5px;
                height: 6px;
            }

            ::-webkit-scrollbar-track {
                box-shadow: inset 0 0 5px #a5aaad;
                border-radius: 10px;
            }

            ::-webkit-scrollbar-thumb {
                background-color: #4f35a1;
                border-radius: 10px;
            }

            ::-webkit-scrollbar-thumb:hover {
                background-color: #a5aaad;
            }

            /* Media Queries */
            @media screen and (max-width: 992px) {
                .grid-container {
                    grid-template-columns: 1fr;
                    grid-template-rows: 0.2fr 3fr;
                    grid-template-areas:
                        "header"
                        "main";
                }

                #sidebar {
                    display: none;
                }

                .menu-icon {
                    display: inline;
                }

                .sidebar-title > span {
                    display: inline;
                }
            }

            @media screen and (max-width: 768px) {
                .main-cards {
                    grid-template-columns: 1fr;
                    gap: 10px;
                    margin-bottom: 0;
                }

                .charts {
                    grid-template-columns: 1fr;
                    margin-top: 30px;
                }
            }

            @media screen and (max-width: 576px) {
                .header-left {
                    display: none;
                }
            }

            .booking-table {
                width: 100%;
                margin-top: 20px;
                border-collapse: collapse;
                overflow: hidden;
                box-shadow: 0 0 20px rgba(0, 0, 0, 0.1);
            }

            .booking-table th,
            .booking-table td {
                padding: 15px;
                text-align: left;
                border-bottom: 1px solid #e6e8ed;
            }

            .booking-table th {
                background-color: #f5f5f5;
                font-weight: bold;
                color: #666666;
            }

            .booking-table tbody tr:hover {
                background-color: #f2f2f2;
            }

            .booking-table button {
                padding: 8px 12px;
                margin-right: 5px;
                cursor: pointer;
                background-color: #4caf50;
                color: #fff;
                border: none;
                border-radius: 4px;
            }

            .booking-table button:hover {
                background-color: #45a049;
            }

            .booking-table button.delete {
                background-color: #cc3c43;
            }

            .booking-table button.delete:hover {
                background-color: #a02b31;
            }

            /* Additional styles for the form to make it more attractive */
            #roomForm {
                max-width: 500px;
                margin: 20px auto;
                background-color: #f9f9f9;
                padding: 20px;
                border: 1px solid #d2d2d3;
                border-radius: 10px;
                box-shadow: 0 6px 7px -4px rgba(0, 0, 0, 0.2);
            }

            #roomForm label {
                display: block;
                margin-bottom: 10px;
                font-weight: 600;
                color: #333;
            }

            #roomForm input,
            #roomForm textarea {
                width: 100%;
                padding: 12px;
                margin-bottom: 20px;
                box-sizing: border-box;
                border: 1px solid #ccc;
                border-radius: 5px;
            }

            #roomDescription {
                height: 60px;
                resize: none;
            }

            #roomImage {
                width: 200px; /* Adjust width as needed */
                height: 200px; /* Adjust height as needed */
            }

            #imagePreview {
                max-width: 200px; /* Set a maximum width for the image */
                max-height: 200px; /* Set a maximum height for the image */
                margin-top: 10px;
                display: none;
            }


            #roomForm button {
                background-color: #246dec;
                color: #fff;
                border: none;
                padding: 15px 20px;
                cursor: pointer;
                border-radius: 5px;
                transition: background-color 0.3s;
            }

            #roomForm button:hover {
                background-color: #1b4ca9;
            }
        </style>
    </head>
    <body>

        <div class="grid-container">
            <!-- Header -->
            <header class="header">
                <div class="menu-icon" onclick="openSidebar()">
                    <span class="material-icons-outlined">menu</span>
                </div>
                <div class="header-left">
                    <h1><center>WELCOME ADMIN</center></h1>
                </div>
                <div class="header-right">
                    <span class="material-icons-outlined">account_circle</span>
                </div>
            </header>
            <!-- End Header -->

            <aside id="sidebar">
                <div class="sidebar-title">
                    <div class="sidebar-brand">
                        <span class="material-icons-outlined">inventory</span> Booking Engine
                    </div>
                    <span class="material-icons-outlined" onclick="closeSidebar()">close</span>
                </div>

                <ul class="sidebar-list">
                    <li class="sidebar-list-item">
                        <a href="admindashboard.html" target="_blank">
                            <span class="material-icons-outlined">dashboard</span> Dashboard
                        </a>
                    </li>

                    <!-- Dropdown Options for Booking -->
                    <li class="sidebar-list-item" id="bookingItem" onclick="toggleBookingOptions()">
                        <a href="javascript:void(0);">
                            <span class="material-icons-outlined">shopping_cart</span>Booking
                            <span class="material-icons-outlined" id="bookingToggleIcon">add</span>
                        </a>
                        <ul class="sub-options" id="bookingOptions" style="display: none;">
                            <li><a href="allbooking.html" style="color: #246dec;"> All Booking</a></li>
                        </ul>

                    </li>
                    <!-- Dropdown Options for Rooms -->
                    <li class="sidebar-list-item" id="roomItem" onclick="toggleNewRoomOptions()">
                        <a href="javascript:void(0);">
                            <span class="material-icons-outlined">shopping_cart</span>Rooms
                            <span class="material-icons-outlined" id="newRoomToggleIcon">add</span>
                        </a>
                        <ul class="sub-options" id="newRoomOptions" style="display: none;">
                            <li><a href="addroom.jsp" style="color: #246dec;"> Add Room</a></li>
                            <li><a href="manageroom.jsp" style="color: #246dec;"> ManageRoom</a></li>
                        </ul>
                    </li>  
                    <li class="sidebar-list-item" id="facilityItem">
                        <a href="javascript:void(0);">
                            <span class="material-icons-outlined">shopping_cart</span>Facility
                            <span class="material-icons-outlined" id="facilityToggleIcon" onclick="toggleFacilityOptions()">add</span>
                        </a>
                        <ul class="sub-options" id="facilityOptions" style="display: none;">
                            <li><a href="addfacility.jsp" style="color: #246dec;"> Add Facility</a></li>
                            <li><a href="managefacility.jsp" style="color: #246dec;"> Manage Facility</a></li>
                        </ul>
                    </li>
                    </li>
                    <li class="sidebar-list-item">
                        <a href="#" target="_blank">
                            <span class="material-icons-outlined">poll</span> Enquiry
                        </a>
                    </li>
                    <li class="sidebar-list-item">
                        <a href="login.html" target="_blank">
                            <span class="material-icons-outlined">settings</span> Logout
                        </a>
                    </li>
                </ul>
            </aside>
            <!-- End Sidebar -->
            <main class="main-container">
                <h1><center>ADD ROOM</center></h1>
                <!-- Corrected form with id="roomForm" -->
                <form id="roomForm" action="addroom" method="post" enctype="multipart/form-data">
                    <label for="roomName">Room Name:</label>
                    <input type="text" id="roomName" name="roomname" required><br><br>

                    <label for="roomDescription">Room Description:</label>
                    <textarea id="roomDescription" name="roomdescription" required></textarea><br><br>

                    <label for="roomPrice">Room Price:</label>
                    <input type="text" id="roomPrice" name="roomprice" required><br><br>

                    <label for="roomPriceChild">Room Price (Child):</label>
                    <input type="text" id="roomPriceChild" name="roompricechild" required><br><br>

                    <label for="roomImage">Room Image:</label>
                    <input type="file" id="roomImage" name="roomimage" accept="image/*" onchange="previewImage(event)" required><br><br>
                    <img id="imagePreview" src="#" alt="Room Image"><br><br>

                    <button type="submit">Add Room</button>
                </form>
            </main>
        </div>

        <!-- JavaScript for sidebar -->
        <script>
                    function toggleFacilityOptions() {
                    const facilityOptions = document.getElementById('facilityOptions');
                            facilityOptions.style.display = facilityOptions.style.display === 'none' ? 'block' : 'none';
                            const facilityToggleIcon = document.getElementById('facilityToggleIcon');
                            facilityToggleIcon.textContent = facilityOptions.style.display === 'none' ? 'add' : 'remove';
                    }

            function openSidebar() {
            document.getElementById("sidebar").classList.add('sidebar-responsive');
            }

            function closeSidebar() {
            document.getElementById("sidebar").classList.remove('sidebar-responsive');
            }

            function toggleBookingOptions() {
            var bookingOptions = document.getElementById("bookingOptions");
                    var bookingToggleIcon = document.getElementById("bookingToggleIcon");
                    if (bookingOptions.style.display === "none") {
            bookingOptions.style.display = "block";
                    bookingToggleIcon.innerText = "remove";
            } else {
            bookingOptions.style.display = "none";
                    bookingToggleIcon.innerText = "add";
            }
            }

            function toggleNewRoomOptions() {
            var newRoomOptions = document.getElementById("newRoomOptions");
                    var newRoomToggleIcon = document.getElementById("newRoomToggleIcon");
                    if (newRoomOptions.style.display === "none") {
            newRoomOptions.style.display = "block";
                    newRoomToggleIcon.innerText = "remove";
            } else {
            newRoomOptions.style.display = "none";
                    newRoomToggleIcon.innerText = "add";
            }
            }

            // Function to preview selected image
            function previewImage(event) {
            var imagePreview = document.getElementById('imagePreview');
                    imagePreview.style.display = 'block';
                    imagePreview.src = URL.createObjectURL(event.target.files[0]);
            }
        </script>
    </body>
</html>
