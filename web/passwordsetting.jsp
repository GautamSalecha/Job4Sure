<%@include file="provider.jsp" %>
<html>
<head>
    <style>
        body {
            background-image: url("images/logo1.png");
            background-repeat: no-repeat;
            background-size: cover;
            background-position: center;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 0;
            background: linear-gradient(to bottom right, #fffefc, #fde9d9);

        }

        .form-container {
            width: 500px;
            margin: 100px auto;
            background-color: rgba(255, 255, 255, 0.85);
            padding: 40px;
            border-radius: 20px;
            box-shadow: 8px 8px 16px rgba(0, 0, 0, 0.3);
        }

        .form-container h2 {
            text-align: center;
            font-size: 24px;
            color: #2e2e2e;
            margin-bottom: 30px;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            font-size: 16px;
            font-weight: bold;
            margin-bottom: 8px;
            color: #333;
        }

        .texttheme {
            width: 100%;
            padding: 10px;
            font-size: 15px;
            border: 1px solid #aaa;
            border-radius: 8px;
            background-color: #f9f9f9;
        }

        .submit-button {
            width: 100%;
            padding: 12px;
            font-size: 16px;
            font-weight: bold;
            background-color: rgba(40, 60, 80, 0.9);
            color: white;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            transition: background 0.3s ease;
        }

        .submit-button:hover {
            background-color: #2c3e50;
        }
    </style>
</head>

<body>
    <div class="form-container">
        <form action="confirmpwd.jsp">
            <h2>Update Your Password</h2>

            <div class="form-group">
                <label for="id">Login ID</label>
                <input type="text" name="id" id="id" class="texttheme" required>
            </div>

            <div class="form-group">
                <label for="opwd">Old Password</label>
                <input type="password" name="opwd" id="opwd" class="texttheme" required>
            </div>

            <div class="form-group">
                <label for="newpwd">New Password</label>
                <input type="password" name="newpwd" id="newpwd" class="texttheme" required>
            </div>

            <div class="form-group">
                <label for="cpwd">Confirm Password</label>
                <input type="password" name="cpwd" id="cpwd" class="texttheme" required>
            </div>

            <input type="submit" value="SUBMIT" class="submit-button">
        </form>
    </div>
</body>
</html>
