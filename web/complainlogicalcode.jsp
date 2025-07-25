<%@page import="java.sql.Connection"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.ResultSet"%>

<%
    String userId=request.getParameter("uid");
    String complain=request.getParameter("comp");
    String status=request.getParameter("status");
    
       Class.forName("com.mysql.jdbc.Driver");
     Connection con =DriverManager.getConnection("jdbc:mysql://localhost:3306/test","root","root");
     PreparedStatement st=con.prepareStatement("Select * from userlogin where id=?");
     st.setString(1,userId);
     ResultSet rs=st.executeQuery();
     if(rs.next())
     {
      PreparedStatement st1=con.prepareStatement("insert into complain (id,complain,status) values(?,?,?)");
      st1.setString(1,userId);
      st1.setString(2,complain);
      st1.setString(3,status);
      st1.executeUpdate();
      con.close();
      response.sendRedirect("provider.jsp");
     }
    else
    {
    out.println("invalid id");
}
    %>