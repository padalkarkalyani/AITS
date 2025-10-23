<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>User Registration</title>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/css/bootstrap.min.css">
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
    <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/js/bootstrap.min.js"></script>

<style>
        
    .brandname:hover{
            text-decoration: none;
            background-color: transparent;
        }
    
    .aits{
            color: cyan;
        }
        
    .crm{
            font-size:25px;
        }
        
    ul{
            list-style-type: none;
            padding:-5px;
            margin:0px;
            background:linear-gradient(to right,slateblue,skyblue);
            width : 100%;
            overflow: hidden;
            font-size: 18px;
            position: sticky;
            top: 0;
            
        }

    li a{
            color: white;
            text-decoration: none;
            padding: 13px 10px;
            margin-top: 10px ;
            display: inline-block;
            float: left;
           
        }
    li a:hover{
            background-color: limegreen;
            color: white;
            text-decoration: none;
            padding-bottom: 10px;
        }

    .datashift{
            float: right;
        }   
        
    .mywell{
            
            width: 35%;
            background: linear-gradient(to right,#000066,#007399);
            color: white;
            margin-top: 30px;
            margin-bottom: 30px;
            margin-left: 32%;
            border-radius: 5px;

        }

    .title{
            margin-bottom: 20px;
        }
        
    .btnclass{
            background-color:#0099cc;
            border-radius: 50px;
        } 
        
    .btnclass:hover{
            background-color: black;
            color: white;
        }     
    </style>
</head>
<body>
    
    <ul>
       <li><a class="brandname">
                 <span class="aits">AITS</span>  
                 <span class="crm">CRM</span>
         </a></li>
        <li><a href="index.html" class="datashift">Log Out</a></li>
         <li><a href="adminDashboard.jsp" class="datashift">Go To Dashboard</a></li>
        <li><a class="datashift">Welcome Admin</a></li>
    </ul>

    <div class="conatiner">
        
         <%@page import="java.sql.*" %>
           
            <%
                int uid= Integer.parseInt(request.getParameter("uid"));
                
                    try
                    {
                        Class.forName("com.mysql.jdbc.Driver");
                        
                        Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/aits_crm_db","root","");
                        Statement st=conn.createStatement();
                        
                        String sql="select*from users where userid="+uid;
                        
                        ResultSet rs=st.executeQuery(sql);
                        
                        
                        while(rs.next())
                        {
                        %> 

           <form name="f1" class="well mywell" method="post" action="UpdateUser_process.jsp">

               <h4 class="text-center title">New User Registration</h4>
            
            <input type="hidden" name="userid" value="<%=rs.getString("USERID")%>">

            <div class="row form-group">
               
                <div class="col-sm-3">
                    <label>First Name</label>
                </div>
                <div class="col-sm-9">
                    <input type="text" name="fname" class="form-control"value="<%=rs.getString("FNAME")%>">
                </div>
                
            </div>

            <div class="row form-group">
                
                <div class="col-sm-3">
                    <label>Last Name</label>
                </div>
                <div class="col-sm-9">
                    <input type="text" name="lname" class="form-control" value="<%=rs.getString("LNAME")%>">
                </div>
                
            </div>

            <div class="row form-group">
                
                <div class="col-sm-3">
                    <label>Phone No</label>
                </div>
                <div class="col-sm-9">
                    <input type="number" name="phoneno" class="form-control" value="<%=rs.getString("PHONENO")%>">
                </div>
                
            </div>

            <div class="row form-group">

                <div class="col-sm-3">
                    <label>Email</label>
                </div>
                <div class="col-sm-9">
                    <input type="email" name="email" class="form-control" value="<%=rs.getString("EMAIL")%>">
                </div>
                
            </div>

            <div class="row form-group">
                
                <div class="col-sm-3">
                    <label>Username</label>
                </div>
                <div class="col-sm-9">
                    <input type="text" name="username" class="form-control" value="<%=rs.getString("USERNAME")%>">
                </div>

            </div>

            <div class="row form-group">
                
                <div class="col-sm-3">
                    <label>Password</label>
                </div>
                <div class="col-sm-9">
                    <input type="password" name="password" class="form-control" value="<%=rs.getString("PASSWORD")%>">
                </div>

            </div>
            
            <div class="row form-group text-center">
                
                <button type="submit" class="btn btnclass">Update user</button>
                <button type="reset" class="btn btnclass">Reset</button>
            </div>
        </form>
         <%
                 } //end of  while loop
                 
                    conn.close();
                 
              }  //end of try
              catch(Exception e)
              {
                  System.out.print(e);
              }  
                    
            %>      
                        
    </div>
    
</body>
</html>