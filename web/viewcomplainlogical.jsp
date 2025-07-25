<%@ page import="java.sql.*" %>
<%@ page import="java.util.*" %>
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

        .complain-container {
            max-width: 1000px;
            margin: 60px auto;
            background: rgba(40, 60, 80, 0.9);
            padding: 30px;
            border-radius: 20px;
            box-shadow: 0 8px 20px rgba(0, 0, 0, 0.25);
        }

        h2 {
            color: white;
            text-align: center;
            margin-bottom: 30px;
            font-size: 28px;
            border-bottom: 2px solid #ccc;
            padding-bottom: 10px;
        }

        table {
            width: 100%;
            border-collapse: collapse;
            background: rgba(255, 255, 255, 0.05);
            color: white;
            border-radius: 10px;
            overflow: hidden;
        }

        th, td {
            padding: 15px;
            text-align: center;
            font-size: 16px;
            border-bottom: 1px solid #999;
        }

        th {
            background-color: #ffa500;
            color: black;
        }

        tr:hover {
            background-color: rgba(255, 255, 255, 0.08);
        }
    </style>
</head>
<body>

<div class="complain-container">
    <h2>User Complaints</h2>

    <%
        Class.forName("com.mysql.jdbc.Driver");
        Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/test", "root", "root");
        PreparedStatement st = con.prepareStatement("SELECT * FROM complain");
        ResultSet rs = st.executeQuery();

        ArrayList<String> list1 = new ArrayList<>();
        ArrayList<String> list2 = new ArrayList<>();
        ArrayList<String> list3 = new ArrayList<>();
        ArrayList<String> list4 = new ArrayList<>();

        while (rs.next()) {
            list1.add(rs.getString(1));
            list2.add(rs.getString(2));
            list3.add(rs.getString(3));
            list4.add(rs.getString(4));
        }
    %>

    <table>
        <tr>
            <th>Complain ID</th>
            <th>User ID</th>
            <th>Complain</th>
            <th>Status</th>
        </tr>
        <%
            for (int i = 0; i < list1.size(); i++) {
        %>
        <tr>
            <td><%= list1.get(i) %></td>
            <td><%= list2.get(i) %></td>
            <td><%= list3.get(i) %></td>
            <td><%= list4.get(i) %></td>
        </tr>
        <% } %>
    </table>
</div>

</body>
</html>
