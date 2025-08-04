<%@page import="java.sql.*,java.util.*"%>
<%@include file="seeker.jsp" %>
<html>
<head>
    <style>
        body {
            margin: 0;
            font-family: Arial, sans-serif;
            background: linear-gradient(to bottom right, #fffefc, #fde9d9);
            padding: 20px;
        }

        .search-section {
            display: flex;
            justify-content: center;
            margin-top: 40px;
        }

        .search-box {
            background: rgba(40, 60, 80, 0.9);
            padding: 20px 30px;
            border-radius: 15px;
            box-shadow: 0 4px 10px rgba(0,0,0,0.2);
            display: flex;
            align-items: center;
            gap: 20px;
            color: white;
        }

        .search-box label {
            color: white;
            font-weight: bold;
        }

        .search-box input[type="text"] {
            background-color: rgba(255, 255, 255, 0.1);
            color: white;
            border: 1px solid #ccc;
            border-radius: 8px;
            padding: 10px;
            font-size: 16px;
            width: 250px;
        }

        .search-box input[type="text"]::placeholder {
            color: #ccc;
        }

        .search-box input[type="submit"] {
            padding: 10px 20px;
            font-size: 16px;
            background-color: #00aaff;
            color: white;
            border: none;
            border-radius: 8px;
            cursor: pointer;
            transition: 0.3s;
        }

        .search-box input[type="submit"]:hover {
            background-color: #007acc;
        }

        .results-container {
            margin-top: 40px;
            display: flex;
            flex-wrap: wrap;
            justify-content: center;
            gap: 30px;
        }

        .job-card {
            background-color: rgba(40, 60, 80, 0.9);
            color: white;
            width: 350px;
            padding: 25px;
            border-radius: 15px;
            box-shadow: 0 4px 12px rgba(0,0,0,0.3);
        }

        .job-title {
            font-size: 22px;
            font-weight: bold;
            margin-bottom: 10px;
            border-bottom: 1px solid #ccc;
            padding-bottom: 5px;
        }

        .job-info {
            font-size: 15px;
            margin-bottom: 8px;
        }

        .note {
            margin-top: 30px;
            text-align: center;
            font-size: 18px;
            color: #333;
        }
    </style>
</head>
<body>

<div class="search-section">
    <form action="searchjob.jsp" method="get" class="search-box">
        <label for="sjob">Search Jobs:</label>
        <input type="text" id="sjob" name="sjob" placeholder="Enter job name">
        <input type="submit" value="Go" name="search">
    </form>
</div>

<%
    String search = request.getParameter("search");
    if (search != null) {
        String searchedjob = request.getParameter("sjob");
        Class.forName("com.mysql.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/test", "root", "root");
        PreparedStatement st = con.prepareStatement("select * from postjob where jobname=?");
        st.setString(1, searchedjob);
        ResultSet rs = st.executeQuery();

        ArrayList<String> names = new ArrayList<>();
        ArrayList<String> jobnames = new ArrayList<>();
        ArrayList<String> jobids = new ArrayList<>();
        ArrayList<String> descs = new ArrayList<>();
        ArrayList<String> durations = new ArrayList<>();
        ArrayList<String> amounts = new ArrayList<>();
        ArrayList<String> addresses = new ArrayList<>();
        ArrayList<String> contacts = new ArrayList<>();
        ArrayList<String> statuses = new ArrayList<>();

        while (rs.next()) {
            names.add(rs.getString(2));
            jobnames.add(rs.getString(3));
            jobids.add(rs.getString(4));
            descs.add(rs.getString(5));
            durations.add(rs.getString(6));
            amounts.add(rs.getString(7));
            addresses.add(rs.getString(8));
            contacts.add(rs.getString(9));
            statuses.add(rs.getString(10));
        }

        if (names.size() > 0) {
%>

<div class="results-container">
<% for (int i = 0; i < names.size(); i++) { %>
    <div class="job-card">
        <div class="job-title"><%= jobnames.get(i) %> (ID: <%= jobids.get(i) %>)</div>
        <div class="job-info"><strong>Name:</strong> <%= names.get(i) %></div>
        <div class="job-info"><strong>Description:</strong> <%= descs.get(i) %></div>
        <div class="job-info"><strong>Duration:</strong> <%= durations.get(i) %></div>
        <div class="job-info"><strong>Amount:</strong> <%= amounts.get(i) %></div>
        <div class="job-info"><strong>Address:</strong> <%= addresses.get(i) %></div>
        <div class="job-info"><strong>Contact:</strong> <%= contacts.get(i) %></div>
        <div class="job-info"><strong>Status:</strong> <%= statuses.get(i) %></div>
    </div>
<% } %>
</div>

<div class="note">
    To apply for the job, go to the <strong>Apply Jobs</strong> section and type the <strong>Job ID</strong>.
</div>

<% } else { %>
    <div class="note">No jobs found with the name "<%= searchedjob %>".</div>
<% } } %>

</body>
</html>
