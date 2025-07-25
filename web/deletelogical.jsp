<%@page import="javax.swing.JOptionPane"%>
<%@page import="java.sql.Connection"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.ResultSet"%>

<%
    String id=request.getParameter("id");
    String password=request.getParameter("pwd");
    
Class.forName("com.mysql.jdbc.Driver");
     Connection con =DriverManager.getConnection("jdbc:mysql://localhost:3306/test","root","root");
     PreparedStatement st=con.prepareStatement("Select * from userlogin where id=? and password=?");
     st.setString(1,id);        
     st.setString(2,password);     
     ResultSet rs=st.executeQuery();
     if(rs.next())
     {
      PreparedStatement st1=con.prepareStatement("delete from userlogin where id=?");
     st1.setString(1,id);
     st1.executeUpdate();
      response.sendRedirect("login.jsp");   

    }
    else
    {
        out.println("invalid id");
    }
    %>