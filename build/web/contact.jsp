<%@include file="header.jsp" %>
<html>
<head>
    <link href="style.css" rel="stylesheet">
    <style>
        body {
            background-image: url('images/cityhome.png'); /* Same as Login/Signup */
            background-size: cover;
            background-attachment: fixed;
            font-family: 'Segoe UI', sans-serif;
        }

        .contact-container {
    display: flex;
    justify-content: center;
    align-items: flex-start;
    margin-top: -10px;  /* changed from 80px to 20px */
    gap: 50px;
    animation: fadeInUp 1s ease-out;
}


        .glass-box {
            background: rgba(255, 255, 255, 0.1);
            backdrop-filter: blur(15px);
            -webkit-backdrop-filter: blur(15px);
            border-radius: 20px;
            box-shadow: 0 8px 32px 0 rgba(0, 0, 0, 0.3);
            padding: 30px;
            width: 400px;
            color: #000;
        }

        .glass-box img {
            height: 60px;
            display: block;
            margin: 0 auto 15px auto;
        }

        .glass-box p {
            text-align: center;
            font-weight: bold;
            margin-bottom: 15px;
        }

        .glass-box h2 {
            text-align: center;
            margin-bottom: 25px;
        }

        .glass-box input, .glass-box textarea, .glass-box select {
            width: 100%;
            padding: 10px;
            margin-bottom: 15px;
            border-radius: 10px;
            border: 1px solid #ccc;
            background-color: rgba(255, 255, 255, 0.6);
        }

        .glass-box input[type="submit"] {
            background-color: #1d3557;
            color: white;
            font-weight: bold;
            cursor: pointer;
            transition: background 0.3s;
        }

        .glass-box input[type="submit"]:hover {
            background-color: #457b9d;
        }

        @keyframes fadeInUp {
            from {
                opacity: 0;
                transform: translateY(50px);
            }
            to {
                opacity: 1;
                transform: translateY(0);
            }
        }
    </style>
</head>
<body>
    <div class="contact-container">
        <!-- LEFT SIDE: Contact Info -->
        <div class="glass-box">
            <img src="images/mail.png" alt="Mail Icon">
            <p>info@job4sure.com</p>
           

            <img src="images/call.png" alt="Phone Icon">
            <p>9343243625</p>

            <img src="images/location.png" alt="Location Icon">
            <p>201, Western Business Center,<br>New Palasia, Indore (MP) - 42001</p>
        </div>

        <!-- RIGHT SIDE: Contact Form -->
        <form action="contactlogicalcode.jsp">
            <div class="glass-box">
                <h2>CONTACT US</h2>
                <input type="text" name="fnm" placeholder="Full Name">
                <input type="number" name="con" placeholder="Contact No.">
                <textarea name="pur" placeholder="Purpose"></textarea>
                <select name="city">
                    <option>Select city</option>
                    <option>Indore</option>
                    <option>Dewas</option>
                    <option>Ujjain</option>
                </select>
                <input type="submit" value="SUBMIT">
            </div>
        </form>
    </div>
</body>
</html>
