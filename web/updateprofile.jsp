<%@page import="java.sql.Connection"%>
<%@page import="java.sql.PreparedStatement"%>
<%@page import="java.sql.DriverManager,java.sql.ResultSet"%>

<%
   
    
    String id=(String)session.getAttribute("session1");
    String name=request.getParameter("fnm");
    String sname=request.getParameter("lnm");
    String contact=request.getParameter("con");
    String aadhar=request.getParameter("adh");
    String email=request.getParameter("mail");
    String dob=request.getParameter("dob");
    String gender=request.getParameter("gen");
    String address=request.getParameter("add");
    String city=request.getParameter("city");
    String state=request.getParameter("state");
    String post=request.getParameter("post");
    
    Class.forName("com.mysql.jdbc.Driver");
    Connection con =DriverManager.getConnection("jdbc:mysql://localhost:3306/test","root","root");
    PreparedStatement st=con.prepareStatement("update userlogin set First_Name=?, Last_Name=?, contact=?, Aadhar=?, Email=?, dob=?, gender=?, address=?, city=?, state=?, post=? where id=?");
    st.setString(1,name);        
    st.setString(2,sname);
    st.setString(3,contact);
    st.setString(4,aadhar);
    st.setString(5,email);
    st.setString(6,dob);
    st.setString(7,gender);
    st.setString(8,address);
    st.setString(9,city);
    st.setString(10,state);
    st.setString(11,post);
    st.setString(12,id);
    st.executeUpdate();
     con.close();
     response.sendRedirect("loadprofile.jsp");
 
    %>