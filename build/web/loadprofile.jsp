<%@page import="java.sql.*" %>
<%
    String id = (String) session.getAttribute("session1");
    Class.forName("com.mysql.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/test", "root", "root");
    PreparedStatement st = con.prepareStatement("SELECT * FROM userlogin WHERE id=?");
    st.setString(1, id);
    ResultSet rs = st.executeQuery();

    String name = "", sname = "", contact = "", aadhar = "", email = "", dob = "", gender = "", address = "", city = "", state = "", post = "";
    if (rs.next()) {
        name = rs.getString(1);
        sname = rs.getString(2);
        contact = rs.getString(3);
        aadhar = rs.getString(4);
        email = rs.getString(5);
        dob = rs.getString(6);
        gender = rs.getString(7);
        address = rs.getString(8);
        city = rs.getString(9);
        state = rs.getString(10);
        post = rs.getString(11);
    }
%>

<%@include file="provider.jsp" %>
<html>
<head>
    <style>
        body {
            margin: 0;
            padding: 0;
            background-image: url("images/logo1.png");
            background-repeat: no-repeat;
            background-size: 100%;
            background-position: center;
            font-family: Arial, sans-serif;
        }

        .update-container {
            max-width: 950px;
            margin: 60px auto;
            background-color: rgba(255, 255, 255, 0.92);
            padding: 40px 50px;
            border-radius: 20px;
            box-shadow: 0 10px 30px rgba(0, 0, 0, 0.3);
        }

        .update-title {
            text-align: center;
            font-size: 30px;
            font-weight: bold;
            color: #14395f;
            margin-bottom: 30px;
            border-bottom: 2px solid #ccc;
            padding-bottom: 10px;
            text-transform: uppercase;
        }

        .update-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(260px, 1fr));
            gap: 25px;
        }

        .update-item {
            display: flex;
            flex-direction: column;
        }

        .update-item label {
            color: #14395f;
            font-weight: bold;
            font-size: 14px;
            margin-bottom: 6px;
        }

        .update-input {
            padding: 10px 14px;
            border-radius: 8px;
            border: 1px solid #ccc;
            background-color: #e8f0fe;
            font-size: 15px;
            color: #333;
            box-shadow: 1px 2px 5px rgba(0, 0, 0, 0.1);
        }

        .submit-btn {
            grid-column: 1 / -1;
            text-align: center;
            margin-top: 30px;
        }

        .submit-btn input {
            background-color: #1d4e89;
            color: white;
            padding: 12px 40px;
            font-size: 16px;
            font-weight: bold;
            border: none;
            border-radius: 12px;
            box-shadow: 2px 4px 8px rgba(0,0,0,0.3);
            text-transform: uppercase;
            cursor: pointer;
            transition: background-color 0.3s ease;
        }

        .submit-btn input:hover {
            background-color: #14395f;
        }
    </style>
</head>
<body>

<div class="update-container">
    <form action="updateprofile.jsp" method="post">
        <div class="update-title">Update Your Profile</div>

        <div class="update-grid">
            <div class="update-item">
                <label>First Name</label>
                <input type="text" name="fnm" value="<%=name%>" class="update-input">
            </div>
            <div class="update-item">
                <label>Last Name</label>
                <input type="text" name="lnm" value="<%=sname%>" class="update-input">
            </div>
            <div class="update-item">
                <label>Contact</label>
                <input type="number" name="con" value="<%=contact%>" class="update-input">
            </div>
            <div class="update-item">
                <label>Aadhar No</label>
                <input type="number" name="adh" value="<%=aadhar%>" class="update-input">
            </div>
            <div class="update-item">
                <label>Email</label>
                <input type="email" name="mail" value="<%=email%>" class="update-input">
            </div>
            <div class="update-item">
                <label>Date of Birth</label>
                <input type="text" name="dob" value="<%=dob%>" class="update-input">
            </div>
            <div class="update-item">
                <label>Gender</label>
                <input type="text" name="gen" value="<%=gender%>" class="update-input">
            </div>
            <div class="update-item">
                <label>Address</label>
                <input type="text" name="add" value="<%=address%>" class="update-input">
            </div>
            <div class="update-item">
                <label>City</label>
                <select name="city" class="update-input">
                    <option value="Indore" <%= "Indore".equals(city) ? "selected" : "" %>>Indore</option>
                    <option value="Dewas" <%= "Dewas".equals(city) ? "selected" : "" %>>Dewas</option>
                    <option value="Ujjain" <%= "Ujjain".equals(city) ? "selected" : "" %>>Ujjain</option>
                </select>
            </div>
            <div class="update-item">
                <label>State</label>
                <select name="state" class="update-input">
                    <option value="Madhya Pradesh" <%= "Madhya Pradesh".equals(state) ? "selected" : "" %>>Madhya Pradesh</option>
                    <option value="Rajasthan" <%= "Rajasthan".equals(state) ? "selected" : "" %>>Rajasthan</option>
                </select>
            </div>
            <div class="update-item">
                <label>Post</label>
                <select name="post" class="update-input">
                    <option value="Job Provider" <%= "Job Provider".equals(post) ? "selected" : "" %>>Job Provider</option>
                    <option value="Job Seeker" <%= "Job Seeker".equals(post) ? "selected" : "" %>>Job Seeker</option>
                </select>
            </div>

            <div class="submit-btn">
                <input type="submit" value="Submit">
            </div>
        </div>
    </form>
</div>

</body>
</html>
