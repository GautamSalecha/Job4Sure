<%@include file="provider.jsp" %>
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
            background: linear-gradient(to bottom right, #fffefc, #fde9d9);
        }

        .form-container {
            width: 600px;
            margin: 120px auto;
            background-color: rgba(255, 255, 255, 0.85);
            padding: 40px;
            border-radius: 20px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.3);
            backdrop-filter: blur(3px);
        }

        .form-container h2 {
            background-color: rgba(40, 60, 80, 0.95);
            color: #fff;
            font-size: 24px;
            padding: 12px;
            border-radius: 10px;
            margin-bottom: 30px;
            text-align: center;
            text-transform: uppercase;
        }

        .form-group {
            margin-bottom: 20px;
        }

        .form-group label {
            display: block;
            font-weight: 600;
            margin-bottom: 6px;
            font-size: 15px;
        }

        .form-group input[type="text"],
        .form-group textarea,
        .form-group select {
            width: 100%;
            padding: 10px;
            font-size: 14px;
            border: 1px solid #ccc;
            border-radius: 8px;
            background-color: #f9f9f9;
        }

        .form-group textarea {
            resize: vertical;
            height: 100px;
        }

        .submit-btn {
            width: 100%;
            padding: 12px;
            font-size: 16px;
            background-color: rgba(40, 60, 80, 1);
            color: white;
            font-weight: bold;
            border: none;
            border-radius: 10px;
            cursor: pointer;
            transition: background 0.3s ease;
        }

        .submit-btn:hover {
            background-color: #003366;
        }
    </style>
</head>

<body>
    <div class="form-container">
        <form action="complainlogicalcode.jsp">
            <h2>Give Your Issue</h2>

            <div class="form-group">
                <label>Login ID</label>
                <input type="text" name="uid" value="<%= session.getAttribute("session1") %>" readonly>
            </div>

            <div class="form-group">
                <label>Complain</label>
                <textarea name="comp" required></textarea>
            </div>

            <div class="form-group">
                <label>Status</label>
                <select name="status" required>
                    <option>Select Status</option>
                    <option>Pending</option>
                    <option>Completed</option>
                </select>
            </div>

            <button type="submit" class="submit-btn">Submit</button>
        </form>
    </div>
</body>
</html>
