<%
    Cookie ck[]=request.getCookies();
    String value="" ;
    if( ck != null)
    {
    for(int i=0 ; i <ck.length; i++ ){
    if(ck[i].getName().equals("job")){
    value=ck[i].getValue();
    }
    }
    }
    %>
<html>
    <link href="style.css" rel="stylesheet">
    <body>
        <%@include file="header.jsp" %>
        <form action="loginlogicalcode.jsp">
        <table  cellspacing="10" cellpadding="10" align="center" border="0"  class="registrationformtheme animate-form">
            <tr align="center" >
                <td colspan="4"><h2> Login </h2></td>
                </tr>
            <tr>
                <td>Login Id</td>
                <td><input type="text" name="id" value="<%=value %>" class="texttheme"></td>
            </tr>
            <tr>
                <td>Password</td>
                <td><input type="password" name="pwd" class="texttheme" ></td>
            </tr>
                <tr align="center">
                    <td colspan="2" >
                        <input type="submit" value="SUBMIT">
                    </td>
                </tr>
        </table>  
              </form>
    </body>         
</html>