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
    
        body{
    	background-image: url("images/enquiry_form.jpg");
        background-size: cover;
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


       <div class="container mycontainer">
           

           <form name="f1" class="form-group" method="post" action="addNewEnquiry.jsp">

                <h3 class="text-center formname"><strong>New Enquiry Form</strong></h3>
                
            	<div class="form-group">
            		<input type="text"  placeholder="First name" name="fname" class="form-control">
            	</div>

            	<div class="form-group">
            		<input type="text"  placeholder="Last name" name="lname" class="form-control">
            	</div>

            	<div class="form-group">
                    <select name="branch" class="form-control">
            			<option disabled selected>
            			 ---select branch---
            			</option>

                                <option value="Computer">Computer</option>
                                <option value="IT">IT</option>
                                <option value="Electronics">Electronics</option>
                                <option value="Mechanical">Mechanical</option>
            		</select>
            	</div>


            	<div class="form-group">

            		<input type="number" placeholder="Phone No" name="phoneno" class="form-control" >
            		
            	</div>

            	<div class="form-group">

            		<input type="text" placeholder="Email " name="email" class="form-control" >
            		
            	</div>

            	<div class="form-group ">

            		<label>Select Gender</label>

            		<input type="radio" name="gender" value="Male"  > Male
            		<input type="radio" name="gender" value="Female" > Female
            	</div>

                <div class="form-group">
            		<label>Candidate Information</label>
            		<input type="text" name="candidateinfo" class="form-control">
            	</div>

                <div class="form-group">
            		<label>Suggested Information</label>
            		<input type="text" name="suggestedinfo" class="form-control">
            	</div>

            	<div class="form-group abc">

            		<label>Select Status</label>

            		<input type="radio" name="status" value="Followup"> FollowUp
            		<input type="radio" name="status" value="Lead" > Lead
            	</div>

            	<button type="submit" class="btn_1 btn-info "> Submit Enquiry </button>
            	<button type="reset" class="btn_2 btn-info "> Reset </button>
   	
            </form>
       </div>
       
</body>
</html>