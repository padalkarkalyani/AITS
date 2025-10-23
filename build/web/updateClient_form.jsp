<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Update Client</title>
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
        
        .formclass
	{
		width: 40%;
		background: linear-gradient(to bottom,#000066,#007399);
		color: white;
                margin-left: 30%;
		margin-top: 30px;
                margin-bottom: 20px;
                padding: 30px;
                padding-bottom: 10px;
		border-radius: 5px;
	}
        
        .formname{
            margin-top: 10px;
            margin-bottom: 20px;
        }

	.btn_1{
	
		color: white;
		border: none;
		border-radius: 50px;
		padding: 8px 20px;
	}
        
        .btn_1:hover{
            background-color: black;
        }

	.btn_2
	{
		border: none;
		border-radius: 50px;
		padding: 8px 20px;
	}
        
        .btn_2:hover{
            background-color: black;
        }
        
    </style>
</head>
<body>
    
   <%
       String name=(String)session.getAttribute("session_username");
    %>
     <ul>
         <li><a class="brandname">
                 <span class="aits">AITS</span>  
                 <span class="crm">CRM</span>
         </a></li>

        <li><a href="index.html" class="datashift">Log Out</a></li>
         <li><a href="employeeDashboard.jsp" class="datashift">Go To Dashboard</a></li>
        <li><a href="#" class="datashift">Welcome <%=name%></a></li>
        
    </ul>

    <div class="conatiner">
        
         <%@page import="java.sql.*" %>
           
            <%
                int id= Integer.parseInt(request.getParameter("id"));
                
                    try
                    {
                        Class.forName("com.mysql.jdbc.Driver");
                        
                        Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/aits_crm_db","root","");
                        Statement st=conn.createStatement();
                        
                        String sql="select * from newclient where clientid="+id;
                        
                        ResultSet rs=st.executeQuery(sql);
                        
                        
                        while(rs.next())
                        {
                        %> 
                       

           <form name="f1" class="form-group formclass" method="post" action="updateClient_process.jsp">

                <h4 class="text-center formname"><strong>Update Client</strong></h4>
                
                 <input type="hidden" name="clientid" value="<%=rs.getString("CLIENTID")%>">
                
            	<div class="row form-group">
                    <div class="col-sm-5">
                        <label>Company Name</label> 
                    </div>
                    <div class="col-sm-7">
                       <input type="text" name="companyname" class="form-control" value="<%=rs.getString("COMPANY_NAME")%>"> 
                    </div>
            	</div>

            	<div class="row form-group">
                    <div class="col-sm-5">
                        <label>Company Location</label> 
                    </div>
                    <div class="col-sm-7">
                       <input type="text" name="companylocation" class="form-control" value="<%=rs.getString("COMPANY_LOCATION")%>"> 
                    </div>
            	</div>

            	
            	<div class="row form-group">
                    <div class="col-sm-5">
                        <label>Company Owner</label> 
                    </div>
                    <div class="col-sm-7">
                       <input type="text" name="owner" class="form-control" value="<%=rs.getString("OWNER")%>"> 
                    </div>
            	</div>

            	<div class="row form-group">
                    <div class="col-sm-5">
                        <label>Official Phone No</label> 
                    </div>
                    <div class="col-sm-7">
                       <input type="number" name="officialphoneno" class="form-control" value="<%=rs.getString("OFFICIAL_PHONENO")%>"> 
                    </div>
            	</div>

                <div class="row form-group">
                    <div class="col-sm-5">
                        <label>Company Website</label> 
                    </div>
                    <div class="col-sm-7">
                       <input type="text" name="companywebsite" class="form-control" value="<%=rs.getString("COMPANY_WEBSITE")%>"> 
                    </div>
            	</div>

                <div class="row form-group">
                    <div class="col-sm-5">
                        <label>Company Address</label> 
                    </div>
                    <div class="col-sm-7">
                       <input type="text" name="companyaddress" class="form-control" value="<%=rs.getString("COMPANY_ADDRESS")%>"> 
                    </div>
            	</div>
                
               <div class="row form-group">
                    <div class="col-sm-5">
                        <label>Contact Person Name</label> 
                    </div>
                    <div class="col-sm-7">
                       <input type="text" name="contactperson_name" class="form-control" value="<%=rs.getString("CONTACT_PERSON_NAME")%>"> 
                    </div>
            	</div>
                
               <div class="row form-group">
                    <div class="col-sm-5">
                        <label>Contact Designation</label> 
                    </div>
                    <div class="col-sm-7">
                       <input type="text" name="contactdesignation" class="form-control" value="<%=rs.getString("CONTACT_DESIGNATION")%>"> 
                    </div>
            	</div>
                
                <div class="form-group text-center">
                   <button type="submit" class="btn_1 btn-info "> Update </button>
                    <button type="reset" class="btn_2 btn-info "> Reset </button>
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