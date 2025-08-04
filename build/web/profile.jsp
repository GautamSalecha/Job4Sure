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
            background: linear-gradient(to bottom right, #fffefc, #fde9d9);
            font-family: 'Segoe UI', Tahoma, Geneva, Verdana, sans-serif;
        }

        .profile-container {
            max-width: 1000px;
            margin: 80px auto;
            background-color: rgba(255, 255, 255, 0.92);
            padding: 40px 50px;
            border-radius: 20px;
            box-shadow: 0 10px 25px rgba(0, 0, 0, 0.2);
        }

        .profile-title {
            text-align: center;
            font-size: 28px;
            font-weight: bold;
            color: #2c3e50;
            margin-bottom: 30px;
            border-bottom: 2px solid #bbb;
            padding-bottom: 10px;
        }

        .edit-icon {
            width: 28px;
            height: 28px;
            margin-left: 10px;
            vertical-align: middle;
            cursor: pointer;
            transition: transform 0.2s ease;
        }

        .edit-icon:hover {
            transform: scale(1.1);
        }

        .profile-grid {
            display: grid;
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
            gap: 25px;
        }

        .profile-item {
            display: flex;
            flex-direction: column;
        }

        .profile-item label {
            font-weight: bold;
            color: #34495e;
            margin-bottom: 6px;
            font-size: 15px;
        }

        .value-box {
            background-color: #f4faff;
            padding: 12px 16px;
            border: 1px solid #c0d8ee;
            border-radius: 10px;
            font-size: 16px;
            color: #2c3e50;
        }
    </style>
</head>
<body>

<div class="profile-container">
    <div class="profile-title">
        User Profile
        <a href="loadprofile.jsp" title="Update Profile">
            <img src="images/resume.png" alt="Edit Profile" class="edit-icon">
        </a>
    </div>

    <div class="profile-grid">
        <div class="profile-item">
            <label>User ID</label>
            <div class="value-box"><%= session.getAttribute("session1") %></div>
        </div>
        <div class="profile-item">
            <label>Post</label>
            <div class="value-box"><%= post %></div>
        </div>
        <div class="profile-item">
            <label>First Name</label>
            <div class="value-box"><%= name %></div>
        </div>
        <div class="profile-item">
            <label>Last Name</label>
            <div class="value-box"><%= sname %></div>
        </div>
        <div class="profile-item">
            <label>Contact</label>
            <div class="value-box"><%= contact %></div>
        </div>
        <div class="profile-item">
            <label>Aadhar No</label>
            <div class="value-box"><%= aadhar %></div>
        </div>
        <div class="profile-item">
            <label>Email ID</label>
            <div class="value-box"><%= email %></div>
        </div>
        <div class="profile-item">
            <label>Date of Birth</label>
            <div class="value-box"><%= dob %></div>
        </div>
        <div class="profile-item">
            <label>Gender</label>
            <div class="value-box"><%= gender %></div>
        </div>
        <div class="profile-item">
            <label>Address</label>
            <div class="value-box"><%= address %></div>
        </div>
        <div class="profile-item">
            <label>City</label>
            <div class="value-box"><%= city %></div>
        </div>
        <div class="profile-item">
            <label>State</label>
            <div class="value-box"><%= state %></div>
        </div>
    </div>
</div>

</body>
</html>
