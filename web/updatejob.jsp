<%@include file="provider.jsp" %>
<html>
<head>
    <style>
        body {
            background: linear-gradient(to bottom right, #fffefc, #fde9d9);
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            margin: 0;
            padding: 0;
        }

        .form-container {
            max-width: 500px;
            margin: 100px auto;
            padding: 40px;
            background-color: white;
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.1);
        }

        h2 {
            text-align: center;
            margin-bottom: 30px;
            font-size: 26px;
            color: #2c2c2c;
        }

        .input-group {
            margin-bottom: 20px;
        }

        .input-group label {
            font-weight: bold;
            display: block;
            margin-bottom: 8px;
            color: #333;
        }

        .input-group input,
        .input-group select {
            width: 100%;
            padding: 12px 15px;
            border-radius: 10px;
            border: 1px solid #ccc;
            font-size: 15px;
            background-color: #eaf0ff; /* Matches passwordsetting light blue input */
            transition: border-color 0.3s, box-shadow 0.3s;
        }

        .input-group input:focus,
        .input-group select:focus {
            outline: none;
            border-color: #4285f4;
            box-shadow: 0 0 5px rgba(66, 133, 244, 0.4);
        }

        .form-footer {
            text-align: center;
            margin-top: 30px;
        }

        input[type="submit"] {
            background-color: #2f4154;
            color: white;
            padding: 12px 40px;
            font-size: 16px;
            font-weight: bold;
            border: none;
            border-radius: 8px;
            box-shadow: 0 5px 10px rgba(0,0,0,0.2);
            cursor: pointer;
            transition: background-color 0.3s ease, transform 0.2s ease;
        }

        input[type="submit"]:hover {
            background-color: #5fa6d6;
            color: #000;
            transform: translateY(-1px);
        }
    </style>
</head>
<body>
    <div class="form-container">
        <form action="updatejoblogical.jsp">
            <h2>Update Job Status</h2>

            <div class="input-group">
                <label for="jobid">Job ID</label>
                <input type="text" id="jobid" name="jobid">
            </div>

            <div class="input-group">
                <label for="jstatus">Job Status</label>
                <select id="jstatus" name="jstatus">
                    <option>Available</option>
                    <option>Completed</option>
                </select>
            </div>

             <div class="form-footer">
                <input type="submit" value="SUBMIT" name="submit">
            </div>
        </form>
    </div>
</body>
</html>
