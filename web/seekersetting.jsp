<html>

<style>
        .tabtheme
         {
             font-size:20px;
             font-family:arial;
             text-align:center;
             background-color:rgba(143,98,52,0.9);
             text-transform: uppercase;
             height: 60px;
         }
                 
    
        body
        {
            background-image:url("images/logo1.png");
            background-repeat:no-repeat;
            background-size:100%;
            background-position: center;
            opacity: inherit;
        }
         .registrationformtheme{
             background-color: rgba(255,239,212,0.7);
             margin-top:40px;
             margin-left:1050px;
             border-radius:30px; 
             BORDER:inset;
             box-shadow: 10px 10px 10px black;
             height: 500px;
             margin-right: 20px;
            }
                     
                      h2{
                          background-color:rgba(143,98,52,1.0);color:white;font-size:35px;font-family: arial;border-radius: 40px;
                          height: 40px;
                          backface-visibility: visible;
                          box-shadow: 2px 2px 2px black; 
                      }
                      .link1{
                          text-decoration:none;
                          color: black;
                      }
        </style>
    <body>
                <%@include file="seeker.jsp" %>

                <table  cellspacing="10" cellpadding="10"  border="0" class="registrationformtheme" style="margin-left: 1040px;margin-top: -21px;              background-color: rgba(255,239,212,0.7);
">
            <tr align="center" >
                <tr align="center">
                    <td><a href="seekerloadprofile.jsp" class="link"><h2>Update Profile</h2></a></td>
                </tr>
                <tr>&nbsp;</tr>
                <

                <tr align="center">
                    <td><a href="seekerpasswordsetting.jsp" class="link"><h2>Update Password</h2></a></td>
                 </tr>
                                 <tr>&nbsp;</tr>
                                 
                   <tr align="center">
                    <td><a href="viewcomplainlogical.jsp" class="link"><h2>Complain</h2></a></td>
                 </tr>
                                 <tr>&nbsp;</tr>
              
                   <tr align="center">
                    <td><a href="contact.jsp" class="link"><h2>contact</h2></a></td>
                 </tr>
                                 <tr>&nbsp;</tr>
                                 
                <tr align="center">

                    <td  align="center"><a href="destroysession.jsp" class="link"><h2>log Out</h2></a></td>
                 </tr>
                                 <tr>&nbsp;</tr>

                <tr align="center">

                    <td><a href="delete.jsp" class="link"><h2>delete Account</h2></a></td>
                </tr>
            </table>
    </body>    
</html>