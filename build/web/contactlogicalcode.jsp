<%@ page import="java.sql.Connection"%>
<%@ page import="java.sql.PreparedStatement"%>
<%@ page import="java.sql.DriverManager"%>
<% 
    String name=request.getParameter("fnm");
    String contact=request.getParameter("con");
    String purpose=request.getParameter("pur");
    String city=request.getParameter("city");
   

Class.forName("com.mysql.jdbc.Driver");
        Connection con =DriverManager.getConnection("jdbc:mysql://localhost:3306/test","root","root");
        PreparedStatement st=con.prepareStatement("insert into contact values(?,?,?,?)");
        st.setString(1,name);
        st.setInt(2,Integer.parseInt(contact));
        st.setString(3,purpose);
        st.setString(4, city);
        st.executeUpdate();
        con.close();
        response.sendRedirect("login.jsp");
       %>