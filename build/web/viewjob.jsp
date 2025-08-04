<%@include file="seeker.jsp" %>
<%@page import="java.sql.*"%>
<html>
<head>
    <style>
        @import url('https://fonts.googleapis.com/css2?family=Poppins:wght@400;600&display=swap');

        body {
            margin: 0;
            padding: 0;
            font-family: 'Poppins', sans-serif;
            background: linear-gradient(to bottom right, #fffefc, #fde9d9);
        }

        .jobs-container {
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            padding: 40px 20px;
            gap: 35px;
        }

        .job-card {
            width: 360px;
            background: rgba(40, 60, 80, 0.9); /* updated color */
            border-radius: 15px;
            padding: 25px 20px;
            box-shadow: 0 8px 18px rgba(0, 0, 0, 0.2);
            color: #fdfdfd;
            transition: transform 0.25s ease, box-shadow 0.25s ease;
        }

        .job-card:hover {
            transform: translateY(-5px);
            box-shadow: 0 12px 24px rgba(0, 0, 0, 0.3);
        }

        .job-title {
            font-size: 20px;
            font-weight: 600;
            color: #ffffff;
            margin-bottom: 12px;
            border-bottom: 2px solid #d6e6ff;
            padding-bottom: 6px;
        }

        .job-info {
            font-size: 15px;
            color: #f0f8ff;
            margin-bottom: 8px;
            line-height: 1.4;
        }

        .apply-button {
            margin-top: 15px;
            display: inline-block;
            padding: 10px 20px;
            background: #d6e6ff;
            color: #283c50;
            text-decoration: none;
            border-radius: 6px;
            font-size: 14px;
            font-weight: 500;
            transition: background 0.3s;
        }

        .apply-button:hover {
            background: #aac9ff;
            color: #182430;
        }
    </style>
</head>
<body>

<div class="jobs-container">
<%
    Class.forName("com.mysql.jdbc.Driver");
    Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/test", "root", "root");
    PreparedStatement st = con.prepareStatement("SELECT * FROM postjob");
    ResultSet rs = st.executeQuery();

    while(rs.next()) {
%>
    <div class="job-card">
        <div class="job-title"><%= rs.getString("jobname") %></div>
        <div class="job-info"><strong>Address:</strong> <%= rs.getString("address") %></div>
        <div class="job-info"><strong>Details:</strong> <%= rs.getString("jobdetail") %></div>
        <div class="job-info"><strong>Time:</strong> <%= rs.getString("time") %></div>
        <div class="job-info"><strong>Amount:</strong> Rs <%= rs.getString("amount") %></div>
        <div class="job-info"><strong>Contact:</strong> <%= rs.getString("contact") %></div>
        <div class="job-info"><strong>Status:</strong> <%= rs.getString("status") %></div>
        <a href="#" class="apply-button">Apply</a>
    </div>
<% } %>
</div>

</body>
</html>
