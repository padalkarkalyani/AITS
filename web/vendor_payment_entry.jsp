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
                padding-right: 30px;
		border-radius: 5px;
	}
        
        .formname{
            margin-top: 30px;
            margin-bottom: 30px;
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
           

           <form name="f1" class="form-group" method="post" action="addVendor_Payment_Entry.jsp">

                <h4 class="text-center formname"><strong>Vendor Payment Entry</strong></h4>
                
            	<div class="row form-group">
                    <div class="col-sm-5">
                        <label>Payment Date</label> 
                    </div>
                    <div class="col-sm-7">
                        <input type="date" name="paymentdate" placeholder="dd-mm-yyyy" class="form-control"> 
                    </div>
            	</div>
                
                <div class="row form-group">
                    <div class="col-sm-5">
                        <label>Company Name</label> 
                    </div>
                    <div class="col-sm-7">
                       <input type="text" name="companyname" class="form-control"> 
                    </div>
            	</div>
                
                <div class="row form-group">
                    <div class="col-sm-5">
                        <label>Company Services</label> 
                    </div>
                    <div class="col-sm-7">
                       <input type="text" name="companyservices" class="form-control"> 
                    </div>
            	</div>

            	<div class="row form-group">
                    <div class="col-sm-5">
                        <label>Owner's First Name</label> 
                    </div>
                    <div class="col-sm-7">
                       <input type="text" name="ownerfname" class="form-control"> 
                    </div>
            	</div>

            	
            	<div class="row form-group">
                    <div class="col-sm-5">
                        <label>Owner's Last Name</label> 
                    </div>
                    <div class="col-sm-7">
                       <input type="text" name="ownerlname" class="form-control"> 
                    </div>
            	</div>

            	<div class="row form-group">
                    <div class="col-sm-5">
                        <label>Payment For</label> 
                    </div>
                    <div class="col-sm-7">
                       <input type="text" name="paymentfor" class="form-control"> 
                    </div>
            	</div>

                <div class="row form-group">
                    <div class="col-sm-5">
                        <label>Payment Mode</label> 
                    </div>
                    <div class="col-sm-7">
                        <input type="radio" name="paymode" value="NetBanking Payment"> NetBanking Payment <br> 
                       <input type="radio" name="paymode" value="Cheque Payment"> Cheque Payment <br>  
                       <input type="radio" name="paymode" value="UPI Payment"> UPI Payment <br>   
                       <input type="radio" name="paymode" value="Cash Payment"> Cash Payment <br>  
                    </div>
            	</div>

                <div class="row form-group">
                    <div class="col-sm-5">
                        <label>Payment Amount</label> 
                    </div>
                    <div class="col-sm-7">
                       <input type="number" name="payamount" class="form-control"> 
                    </div>
            	</div>
                
               <div class="row form-group">
                    <div class="col-sm-5">
                        <label>Payment Entry By</label> 
                    </div>
                    <div class="col-sm-7">
                        <input type="text" name="paymentby" value="<%=name%>" class="form-control"> 
                    </div>
            	</div>
                   
                <div class="form-group text-center">
                   <button type="submit" class="btn_1 btn-info "> Submit </button>
                    <button type="reset" class="btn_2 btn-info "> Reset </button>
            	</div>

            </form>
       </div>
       
</body>
</html>