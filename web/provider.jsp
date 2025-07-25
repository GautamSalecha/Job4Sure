<%@include file="webguard.jsp" %>
<html>
<head>
    <style>
        * {
            margin: 0;
            padding: 0;
            box-sizing: border-box;
        }

        body {
            background-image: url("images/logo1.png");
            background-size: cover;
            background-position: center;
            background-repeat: no-repeat;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            color: #333;
        }

        .navbar {
            background-color: rgba(40, 60, 80, 0.9);
            display: flex;
            justify-content: space-between;
            align-items: center;
            padding: 0 40px;
            height: 70px;
            box-shadow: 0 4px 12px rgba(0, 0, 0, 0.25);
        }

        .logo-circle {
            width: 50px;
            height: 50px;
            background-color: #fff;
            border-radius: 50%;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        .logo-circle img {
            height: 30px;
            border-radius: 10px;
        }

        .nav-links {
            display: flex;
            gap: 30px;
            align-items: center;
            position: relative;
        }

        .nav-links a,
        .dropbtn {
            text-decoration: none;
            color: #fff;
            font-weight: 600;
            font-size: 16px;
            text-transform: uppercase;
            position: relative;
            padding-bottom: 5px;
            background: none;
            border: none;
            cursor: pointer;
            transition: color 0.3s ease;
        }

        .nav-links a::after,
        .dropbtn::after {
            content: "";
            position: absolute;
            left: 0;
            bottom: 0;
            width: 0%;
            height: 2px;
            background-color: #ffcc00;
            transition: width 0.3s ease;
        }

        .nav-links a:hover::after,
        .dropbtn:hover::after {
            width: 100%;
        }

        .nav-links a:hover,
        .dropbtn:hover {
            color: #ffcc00;
        }

        .dropdown {
            position: relative;
            display: flex;
            align-items: center;
        }

        .dropdown-content {
            display: none;
            position: absolute;
            background-color: rgba(255, 255, 255, 0.95);
            min-width: 180px;
            top: 100%;
            left: 0;
            box-shadow: 0px 8px 16px rgba(0, 0, 0, 0.3);
            z-index: 1;
            border-radius: 8px;
        }

        .dropdown-content a {
            color: #2e2e2e;
            padding: 12px 16px;
            text-decoration: none;
            display: block;
            font-size: 14px;
            font-weight: 500;
        }

        .dropdown-content a:hover {
            background-color: #f0f0f0;
        }

        .dropdown:hover .dropdown-content {
            display: block;
        }

        .main-box {
            width: 600px;
            margin: 100px auto 0 auto;
            background-color: rgba(255, 255, 255, 0.75);
            padding: 40px;
            border-radius: 20px;
            box-shadow: 10px 10px 20px rgba(0, 0, 0, 0.3);
            text-align: center;
            backdrop-filter: blur(3px);
        }

        .main-box h2 {
            font-size: 28px;
            color: #2e2e2e;
            margin-bottom: 15px;
        }

        .main-box p {
            font-size: 16px;
            color: #555;
        }
    </style>
</head>

<body>

    <div class="navbar">
        <div class="logo-circle">
            <img src="images/nam.png" alt="Logo">
        </div>
        <div class="nav-links">
            <a href="providerhome.jsp">Home</a>
            <a href="jobpost.jsp">Post Job</a>
            <a href="updatejob.jsp">Update Job</a>

            <div class="dropdown">
                <button class="dropbtn">Settings</button>
                <div class="dropdown-content">
                    <a href="loadprofile.jsp">Update Profile</a>
                    <a href="passwordsetting.jsp">Update Password</a>
                    <a href="complain.jsp">Complain</a>
                    <a href="contact.jsp">Contact</a>
                    <a href="destroysession.jsp">Logout</a>
                    <a href="delete.jsp">Delete Account</a>
                </div>
            </div>

            <a href="profile.jsp">Profile</a>
        </div>
    </div>

</body>
</html>
