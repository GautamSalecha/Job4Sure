<html>
    <body>
        <%@page import="java.sql.PreparedStatement"%>
        <%@page import="java.sql.Connection"%>
        <%@page import="java.sql.DriverManager"%>
        <%@page import="java.sql.ResultSet,java.util.ArrayList"%>
        <style>
            .showtable{
                background-color: rgba(255,239,212,0.7);
                border-color: black;
                border-width: 10px;
                border:inset;
            }
        </style>
        
        <%
            Class.forName("com.mysql.jdbc.Driver");
    Connection con =DriverManager.getConnection("jdbc:mysql://localhost:3306/test","root","root");
     PreparedStatement st=con.prepareStatement("select * from userlogin");
     ResultSet rs=st.executeQuery();
     ArrayList list1=new ArrayList();
     ArrayList list2=new ArrayList();
     ArrayList list3=new ArrayList();
     ArrayList list4=new ArrayList();
     ArrayList list5=new ArrayList();
     ArrayList list6=new ArrayList();
     ArrayList list7=new ArrayList();
     ArrayList list8=new ArrayList();
     ArrayList list9=new ArrayList();
     ArrayList list10=new ArrayList();
     ArrayList list11=new ArrayList();
     ArrayList list12=new ArrayList();
     ArrayList list13=new ArrayList();

     while(rs.next())
     {
     list1.add(rs.getString(1));
     list2.add(rs.getString(2));
     list3.add(rs.getString(3));
     list4.add(rs.getString(4));
     list5.add(rs.getString(5));
     list6.add(rs.getString(6));
     list7.add(rs.getString(7));
     list8.add(rs.getString(8));
     list9.add(rs.getString(9));
     list10.add(rs.getString(10));
     list11.add(rs.getString(11));
     list12.add(rs.getString(12));
     list13.add(rs.getString(13));
}
     %>
     <div>
     <table width="50%" align="left" cellspacing="20" class="showtable">
         <tr align="center" style="background-color: rgba(143,98,52,0.9); color: white;">
             <td>First Name</td>
             <td>Last Name</td>
             <td>Contact</td>
             <td>Aadhar No</td>
             <td>Email Id</td>
             <td>DOB</td>
              <td>Gender</td>
              <td>Address</td>
              <td>City</td>
              <td>State</td>
              <td>id</td>
              <td>password</td>

         </tr>
         
         <%
             for(int i=0;i<list1.size();i++)
             {
         %>
         <tr align="center">
             <td><%=list1.get(i)%></td>
             <td><%=list2.get(i)%></td>
             <td><%=list3.get(i)%></td>
             <td><%=list4.get(i)%></td>
             <td><%=list5.get(i)%></td>
             <td><%=list6.get(i)%></td>
             <td><%=list8.get(i)%></td>
             <td><%=list9.get(i)%></td>
             <td><%=list10.get(i)%></td>
             <td><%=list11.get(i)%></td>
             <td><%=list12.get(i)%></td>
             <td><%=list13.get(i)%></td>
         </tr>
         <%}%>
         </table>
         </div>
    </body>
</html>