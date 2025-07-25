<%@include file="provider.jsp" %>
<html>
<head>
    <style>
        body {
            margin: 0;
            padding: 0;
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
            background: linear-gradient(to bottom right, #fffefc, #fde9d9);
        }

        .form-wrapper {
            max-width: 600px;
            margin: 90px auto;
            background: rgba(255, 255, 255, 0.8);
            padding: 40px 30px;
            border-radius: 20px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.2);
        }

        h2 {
            text-align: center;
            font-size: 26px;
            font-weight: bold;
            color: #2d2d2d;
            margin-bottom: 30px;
        }

        .input-group {
            margin-bottom: 18px;
        }

        .input-group label {
            display: block;
            font-weight: bold;
            margin-bottom: 6px;
            color: #333;
        }

        .input-group input,
        .input-group textarea,
        .input-group select {
            width: 100%;
            padding: 12px;
            border: 1px solid #ccc;
            border-radius: 8px;
            font-size: 15px;
            background-color: #eaf0ff;
            color: #000;
            transition: all 0.3s ease;
        }

        .input-group input:focus,
        .input-group textarea:focus,
        .input-group select:focus {
            border-color: #3399ff;
            outline: none;
            box-shadow: 0 0 6px rgba(0, 119, 255, 0.4);
        }

        .input-group textarea {
            resize: vertical;
        }

        .form-footer {
            text-align: center;
            margin-top: 30px;
        }

        input[type="submit"] {
            background-color: #2f4353;
            color: white;
            padding: 12px 30px;
            font-size: 15px;
            font-weight: bold;
            border: none;
            border-radius: 10px;
            cursor: pointer;
            transition: background-color 0.3s ease;
            box-shadow: 3px 3px 10px rgba(0, 0, 0, 0.2);
        }

        input[type="submit"]:hover {
            background-color: #66ccff;
            color: black;
        }
    </style>
</head>
<body>
    <div class="form-wrapper">
        <form action="jobpostlogicalcode.jsp">
            <h2>Post a Job</h2>

            <div class="input-group">
                <label for="id">Your ID</label>
                <input type="text" id="id" name="id" value="<%= session.getAttribute("session1") %>" readonly>
            </div>

            <div class="input-group">
                <label for="pname">Provider Name</label>
                <input type="text" id="pname" name="pname">
            </div>

            <div class="input-group">
                <label for="jname">Job Name</label>
                <textarea id="jname" name="jname" rows="2"></textarea>
            </div>

            <div class="input-group">
                <label for="jobid">Job ID</label>
                <input type="text" id="jobid" name="jobid">
            </div>

            <div class="input-group">
                <label for="jdetail">Job Details</label>
                <input type="text" id="jdetail" name="jdetail">
            </div>

            <div class="input-group">
                <label for="time">Timing</label>
                <input type="text" id="time" name="time">
            </div>

            <div class="input-group">
                <label for="amt">Amount</label>
                <input type="text" id="amt" name="amt">
            </div>

            <div class="input-group">
                <label for="paddress">Provider Address</label>
                <textarea id="paddress" name="paddress" rows="2"></textarea>
            </div>

            <div class="input-group">
                <label for="con">Contact Number</label>
                <input type="number" id="con" name="con">
            </div>

            <div class="input-group">
                <label for="status">Status</label>
                <select id="status" name="Status">
                    <option>Select status</option>
                    <option>Available</option>
                    <option>Completed</option>
                </select>
            </div>

            <div class="form-footer">
                <input type="submit" value="SUBMIT">
            </div>
        </form>
    </div>
</body>
</html>
