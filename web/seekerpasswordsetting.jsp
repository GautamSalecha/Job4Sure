<%@ page session="true" %>
<%@ include file="seeker.jsp" %>
<html>
<head>
    <style>
        body {
            margin: 0;
            padding: 0;
            background: linear-gradient(to bottom right, #fffefc, #fde9d9);
            font-family: Arial, sans-serif;
        }

        .profile-container {
            max-width: 900px;
            margin: 60px auto;
            background: rgba(40, 60, 80, 0.9);
            padding: 40px;
            border-radius: 20px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.25);
        }

        .profile-title {
            text-align: center;
            font-size: 30px;
            margin-bottom: 40px;
            font-weight: bold;
            color: #ffffff;
            border-bottom: 2px solid #aaa;
            padding-bottom: 10px;
        }

        .profile-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(300px, 1fr));
            gap: 30px;
        }

        .profile-item {
            display: flex;
            flex-direction: column;
        }

        .profile-item label {
            font-weight: bold;
            color: #f0f0f0;
            margin-bottom: 8px;
            font-size: 15px;
        }

        .input-box {
            padding: 12px 15px;
            font-size: 16px;
            border-radius: 10px;
            border: 1px solid #aac3d3;
            background-color: rgba(255, 255, 255, 0.05);
            color: white;
        }

        .update-btn {
            margin-top: 30px;
            text-align: center;
        }

        .update-btn input {
            padding: 12px 30px;
            font-size: 16px;
            font-weight: bold;
            background-color: rgba(255, 255, 255, 0.05);
            border: none;
            border-radius: 8px;
            color: white;
            cursor: pointer;
            transition: background-color 0.3s;
        }

        .update-btn input:hover {
            background-color: rgba(255, 255, 255, 0.1);
        }

    </style>
</head>
<body>

<div class="profile-container">
    <div class="profile-title">Update Password</div>
    <form action="confirmpwd.jsp">
        <div class="profile-grid">
            <div class="profile-item">
                <label>Login ID</label>
                <input type="text" name="id" class="input-box" required>
            </div>
            <div class="profile-item">
                <label>Old Password</label>
                <input type="password" name="opwd" class="input-box" required>
            </div>
            <div class="profile-item">
                <label>New Password</label>
                <input type="password" name="newpwd" class="input-box" required>
            </div>
            <div class="profile-item">
                <label>Confirm Password</label>
                <input type="password" name="cpwd" class="input-box" required>
            </div>
        </div>

        <div class="update-btn">
            <input type="submit" value="Update Password">
        </div>
    </form>
</div>

</body>
</html>
