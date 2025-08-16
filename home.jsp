<!DOCTYPE html>
<html>
    <head>
        <link rel="preconnect" href="https://fonts.googleapis.com">
<link rel="preconnect" href="https://fonts.gstatic.com" crossorigin>
<link href="https://fonts.googleapis.com/css2?family=Montserrat:ital,wght@0,100..900;1,100..900&family=Rubik:ital,wght@0,300..900;1,300..900&display=swap" rel="stylesheet">
<title>Hotel Management System</title>
<link rel="stylesheet" href="style.css">
<style>
    body{
        background-image: url("khushi.jpg");
    }
    ul a{
    text-decoration-line: none;
    color: black;
}
ul li a:hover {
    text-decoration:solid; 
    color:coral; 
  }
</style>
    </head>
<body>
    <!-- <img src="flower.jpg"> -->

    <div id="header">
        <div>
            <h1 style="text-align: center;">Hotel Management System</h1>

        </div>
        <div id="navigation">
            <ul>
                <li>
                    <a href="index.html">Home</a>
                </li>
                <li>
                    <a href="about.html">About</a>
                </li>
                <li>
                    <a href="Rooms.jsp">Rooms</a>
                </li>
                
                <li>
                    <a href="foodOrder.jsp">Food</a>
                </li>
                <li>
                    <a href="#" onclick="confirmLogout()">Logout</a>
                </li>
                
                <script>
                function confirmLogout() {
                    if (confirm("Are you sure you want to logout and delete your account?")) {
                        window.location.href = 'logout.jsp';
                    }
                }
                </script>
                <li>
                    <a href="contact.html">Contact</a>
                </li>
                
            </ul>
        </div>
    </div>

    <div id="footer">
        &copy;2025 ArushiKhushi - All Rights Reserved
    </div>
</body>
    </html>