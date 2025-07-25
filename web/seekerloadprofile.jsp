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

<%@include file="seeker.jsp" %>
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
            grid-template-columns: repeat(auto-fit, minmax(250px, 1fr));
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
            background-color: rgba(255, 255, 255, 0.05);
            border: none;
            border-radius: 8px;
            color: white;
            cursor: pointer;
            transition: background-color 0.3s;
        }

        .update-btn input:hover {
            background-color: rgba(255, 255, 255, 0.05);
        }

    </style>
</head>
<body>

<div class="profile-container">
    <div class="profile-title">Update Profile</div>
    <form action="seekerupdateprofile.jsp">
        <div class="profile-grid">
            <div class="profile-item">
                <label>First Name</label>
                <input type="text" name="fnm" value="<%= name %>" class="input-box">
            </div>
            <div class="profile-item">
                <label>Last Name</label>
                <input type="text" name="lnm" value="<%= sname %>" class="input-box">
            </div>
            <div class="profile-item">
                <label>Contact</label>
                <input type="text" name="con" value="<%= contact %>" class="input-box">
            </div>
            <div class="profile-item">
                <label>Aadhar No</label>
                <input type="text" name="adh" value="<%= aadhar %>" class="input-box">
            </div>
            <div class="profile-item">
                <label>Email ID</label>
                <input type="email" name="mail" value="<%= email %>" class="input-box">
            </div>
            <div class="profile-item">
                <label>Date of Birth</label>
                <input type="text" name="dob" value="<%= dob %>" class="input-box">
            </div>
            <div class="profile-item">
                <label>Gender</label>
                <input type="text" name="gen" value="<%= gender %>" class="input-box">
            </div>
            <div class="profile-item">
                <label>Address</label>
                <input type="text" name="add" value="<%= address %>" class="input-box">
            </div>
            <div class="profile-item">
                <label>City</label>
                <select name="city" class="input-box">
                    <option value="Indore" <%= "Indore".equals(city) ? "selected" : "" %>>Indore</option>
                    <option value="Dewas" <%= "Dewas".equals(city) ? "selected" : "" %>>Dewas</option>
                    <option value="Ujjain" <%= "Ujjain".equals(city) ? "selected" : "" %>>Ujjain</option>
                </select>
            </div>
            <div class="profile-item">
                <label>State</label>
                <select name="state" class="input-box">
                    <option value="Madhya Pradesh" <%= "Madhya Pradesh".equals(state) ? "selected" : "" %>>Madhya Pradesh</option>
                    <option value="Rajasthan" <%= "Rajasthan".equals(state) ? "selected" : "" %>>Rajasthan</option>
                </select>
            </div>
            <div class="profile-item">
                <label>Post</label>
                <select name="post" class="input-box">
                    <option value="Job Provider" <%= "Job Provider".equals(post) ? "selected" : "" %>>Job Provider</option>
                    <option value="Job Seeker" <%= "Job Seeker".equals(post) ? "selected" : "" %>>Job Seeker</option>
                </select>
            </div>
        </div>

        <div class="update-btn">
            <input type="submit" value="Update">
        </div>
    </form>
</div>

</body>
</html>
