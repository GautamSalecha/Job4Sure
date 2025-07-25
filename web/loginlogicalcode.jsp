<%@page import="java.sql.Connection"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.DriverManager"%>
<%@page import="java.sql.ResultSet"%>
<%@page import="javax.swing.JOptionPane"%>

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
     Cookie ck=new Cookie("job",id);
     ck.setMaxAge(1000000);
     response.addCookie(ck);
     session.setAttribute("session1", id);
     String post = rs.getString(11);
     
     if(post.equalsIgnoreCase("Job Provider")){
     
      response.sendRedirect("providerhome.jsp");
    }
    if(post.equalsIgnoreCase("Job Seeker")){
      response.sendRedirect("seekerhome.jsp");
    }
}
    else
    {
        out.println("invalid id");
        JOptionPane.showMessageDialog(null,"Invalid ID or PASSWORD");
    }
    %>