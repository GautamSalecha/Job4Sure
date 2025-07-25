<%@page import="java.sql.Connection"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.ResultSet"%>

<%
     String id=request.getParameter("id");
    String newPwd=request.getParameter("pwd");
    
     Class.forName("com.mysql.jdbc.Driver");
     Connection con =DriverManager.getConnection("jdbc:mysql://localhost:3306/test","root","root");
     PreparedStatement st=con.prepareStatement("update userlogin set password=? where id=?");
     st.setString(1,newPwd);     
     st.setString(2,id);  
     st.executeUpdate();
    con.close();
    response.sendRedirect("login.jsp");
%>

