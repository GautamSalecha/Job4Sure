<html>
    <link href="style.css" rel="stylesheet">
    <body>
        <%@include file="header.jsp" %>
        <br><br>
        <form action="signuplogicalcode.jsp">
        <table  cellspacing="10" cellpadding="10" align="center" border="0"  class="registrationformtheme1 animate-form" cellspacing="10" cellpadding="10" align="center" border="0">
            <tr align="center" >
                <td colspan="4"><h2> GET REGISTERED - JOB PROVIDER & JOB SEEKER</h2></td>
            </tr>
            <tr>
                <td>Create ID :</td>
                <td><input type="text" name="id" class="texttheme"></td>
                <td>Create Password :</td>
                <td><input type="password" name="pwd" class="texttheme"></td>
                
            </tr>
            </tr>
            <tr>
                <td>First Name</td>
                <td><input type="text" name="fnm" class="texttheme"></td><!-- comment -->
                <td>Last Name</td>
                <td><input type="text" name="lnm"class="texttheme"></td>
                
            </tr>
            <tr>
                <td>Contact</td>
                <td><input type="number" name="con" class="texttheme"></td>
                <td>Aadhar No</td>
                <td><input type="number" name="adh" class="texttheme"></td>
                
            </tr>
            <tr>
                <td>Email Id</td>
                <td><input type="email" name="mail" class="texttheme"></td>
                <td>DOB</td>
                 <td><input type="date" name="dob" class="texttheme"></td>
               
            </tr>
            <tr>
                <td>Gender</td>
                <td><input type="text" name="gen"class="texttheme"></td>
                 <td>Address</td>
                <td><textarea name="add" class="texttheme"></textarea></td>
                 
            </tr>
            <tr>
               
                <td>City</td> 
                <td><select name="city" class="texttheme">
                        <option>Select city</option><!-- comment -->
                        <option>Indore</option> 
                        <option>Dewas</option> 
                        <option>Ujjain</option> 
                    </selct>   
                    <td>State</td> 
                <td><select name="state" class="texttheme">
                        <option>Select state</option><!-- comment -->
                        <option>Madhya Pradesh</option>  
                </tr> 
                <tr align="center">
                    
                    <td colspan="4"><select name="post" class="texttheme">
                                    <option>select Post</option>
                                    <option>Job Provider</option>
                                    <option>Job Seeker</option>
                        </select></td></tr>
                <tr align="center">
                    <td colspan="4">
                      <input type="submit">
                    </td>
                </tr>
        </table>
        </form>
    </body>         
</html>