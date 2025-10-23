<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Academic CRM</title>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/css/bootstrap.min.css">
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
    <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/js/bootstrap.min.js"></script>

<style type="text/css">
    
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

	.mycontainer
	{
		width: 40%;
		background: linear-gradient(to bottom,#000066,#007399);
		color: white;
		margin-top: 30px;
                margin-bottom: 30px;
		border-radius: 5px;
	}
        
        .formname{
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

         body

        {
    	background-image: url("images/enquiryform.jpg");
        background-size: cover;
        }
	

</style>

</head>
<body>

    <ul>
         <li><a href="#" class="brandname">
                 <span class="aits">AITS</span>  
                 <span class="crm">CRM</span>
         </a></li>

        <li><a href="index.html" class="datashift">Log Out</a></li>
         <li><a href="employeeDashboard.jsp" class="datashift">Go To Dashboard</a></li>
        <li><a href="#" class="datashift">Welcome Admin</a></li>
        
    </ul>

       <div class="container mycontainer">
           
            <%@page import="java.sql.*" %>
           
            <%
                int idx= Integer.parseInt(request.getParameter("id"));
                
                    try
                    {
                        Class.forName("com.mysql.jdbc.Driver");
                        
                        Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/aits_crm_db","root","");
                        Statement st=conn.createStatement();
                        
                        String sql="select*from newenquiry where enquiryid="+idx;
                        
                        ResultSet rs=st.executeQuery(sql);
                        
                        
                        while(rs.next())
                        {
                        %> 
           

           <form name="f1" class="form-group" method="post" action="updateEnquiry_process.jsp">

                <h3 class="text-center formname"><strong>New Enquiry Form</strong></h3>
                
                <input type="hidden" name="enquiryid" value="<%=rs.getString("ENQUIRYID")%>">
                
            	<div class="form-group">
            		<input type="text"  placeholder="First name" name="fname" class="form-control"value="<%=rs.getString("FNAME")%>">
            	</div>

            	<div class="form-group">
            		<input type="text"  placeholder="Last name" name="lname" class="form-control"value="<%=rs.getString("LNAME")%>">
            	</div>

            	<div class="form-group">
                    <select name="branch" class="form-control" value="<%=rs.getString("BRANCH")%>">
            			<option disabled selected>
            			 ---select branch---
            			</option>

                                <option value="Computer"<%=rs.getString("BRANCH").equals("Computer")?"selected":""%>>Computer</option>
                                <option value="IT"<%=rs.getString("BRANCH").equals("IT")?"selected":""%>>IT</option>
                                <option value="Electronics"<%=rs.getString("BRANCH").equals("Electronics")?"selected":""%>>Electronics</option>
                                <option value="Mechanical"<%=rs.getString("BRANCH").equals("Mechanical")?"selected":""%>>Mechanical</option>
            		</select>
            	</div>


            	<div class="form-group">

            		<input type="number" placeholder="Phone No" name="phoneno" class="form-control"value="<%=rs.getString("PHONENO")%>" >
            		
            	</div>

            	<div class="form-group">

            		<input type="text" placeholder="Email " name="email" class="form-control" value="<%=rs.getString("EMAIL")%>" >
            		
            	</div>

            	<div class="form-group ">

            		<label>Select Gender</label>

            		<input type="radio" name="gender" value="Male"<%=rs.getString("GENDER").equals("Male")?"checked":""%>> Male
                        <input type="radio" name="gender" value="Female"<%=rs.getString("GENDER").equals("Female")?"checked":""%>> Female
            	</div>

                <div class="form-group">
            		<label>Candidate Information</label>
            		<input type="text" name="candidateinfo" class="form-control" value="<%=rs.getString("CANDIDATEINFO")%>">
            	</div>

                <div class="form-group">
            		<label>Suggested Information</label>
            		<input type="text" name="suggestedinfo" class="form-control" value="<%=rs.getString("SUGGESTEDINFO")%>">
            	</div>

            	<div class="form-group">

            		<label>Select Status</label>

            		<input type="radio" name="status" value="FollowUp"<%=rs.getString("STATUS").equals("FollowUp")?"checked":""%>> FollowUp
            		<input type="radio" name="status" value="Lead"<%=rs.getString("STATUS").equals("Lead")?"checked":""%> > Lead
            	</div>

            	<button type="submit" class="btn_1 btn-info "> Update Enquiry </button>
            	<button type="reset" class="btn_2 btn-info "> Reset </button>
   	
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
