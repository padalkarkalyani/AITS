<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Update Employee Payment</title>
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
    
    <script>
    
    function final_pay()
    {
        var wages = document.f1.wages.value;
        var wdays = document.f1.wdays.value;
        var incentive = document.f1.incentive.value;
        
        var pay = (wages * wdays) + parseInt(incentive);
        
        document.f1.totalpayment.value = pay;
    }
</script>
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
                        
                        String sql="select * from employee_payment_entry where entryid="+id;
                        
                        ResultSet rs=st.executeQuery(sql);
                        
                        
                        while(rs.next())
                        {
                        %> 
                       

           <form name="f1" class="form-group formclass" method="post" action="update_employeepayment_process.jsp">

                <h4 class="text-center formname"><strong>Update Employee Payment</strong></h4>
                
                 <input type="hidden" name="entryid" value="<%=rs.getString("ENTRYID")%>">
                
            	<div class="row form-group">
                    <div class="col-sm-5">
                        <label>Payment Date</label> 
                    </div>
                    <div class="col-sm-7">
                       <input type="date" name="paymentdate" class="form-control" value="<%=rs.getString("PAYMENT_DATE")%>"> 
                    </div>
            	</div>
                
                <div class="row form-group">
                    <div class="col-sm-5">
                        <label>First Name</label> 
                    </div>
                    <div class="col-sm-7">
                       <input type="text" name="fname" class="form-control" value="<%=rs.getString("FNAME")%>"> 
                    </div>
            	</div>
                
                <div class="row form-group">
                    <div class="col-sm-5">
                        <label>Last Name</label> 
                    </div>
                    <div class="col-sm-7">
                       <input type="text" name="lname" class="form-control" value="<%=rs.getString("LNAME")%>"> 
                    </div>
            	</div>

            	<div class="row form-group">
                    <div class="col-sm-5">
                        <label>Wages</label> 
                    </div>
                    <div class="col-sm-7">
                        <input type="number" name="wages" class="form-control" onkeyup="final_pay()" value="<%=rs.getString("WAGES")%>"> 
                    </div>
            	</div>
     
                <div class="row form-group">
                    <div class="col-sm-5">
                        <label>Working Days</label> 
                    </div>
                    <div class="col-sm-7">
                       <input type="number" name="wdays" class="form-control" onkeyup="final_pay()" value="<%=rs.getString("WDAYS")%>"> 
                    </div>
            	</div>

            	<div class="row form-group">
                    <div class="col-sm-5">
                        <label>Incentive</label> 
                    </div>
                    <div class="col-sm-7">
                       <input type="number" name="incentive" class="form-control"onkeyup="final_pay()" value="<%=rs.getString("INCENTIVE")%>"> 
                    </div>
            	</div>
                
                 <div class="row form-group">
                    <div class="col-sm-5">
                        <label>Total Payment</label> 
                    </div>
                    <div class="col-sm-7">
                       <input type="number" name="totalpayment" class="form-control" value="<%=rs.getString("TOTAL_PAYMENT")%>"> 
                    </div>
            	</div>

                <div class="row form-group">
                    <div class="col-sm-5">
                        <label>Payment Mode</label> 
                    </div>
                    <div class="col-sm-7">
                        <input type="radio" name="paymode" value="NetBanking Payment" <%=rs.getString("PAYMENT_MODE").equals("NetBanking Payment")?"checked":""%>> NetBanking Payment <br> 
                       <input type="radio" name="paymode" value="Cheque Payment" <%=rs.getString("PAYMENT_MODE").equals("Cheque Payment")?"checked":""%>> Cheque Payment <br>  
                       <input type="radio" name="paymode" value="UPI Payment" <%=rs.getString("PAYMENT_MODE").equals("UPI Payment")?"checked":""%>> UPI Payment <br>   
                       <input type="radio" name="paymode" value="Cash Payment" <%=rs.getString("PAYMENT_MODE").equals("Cash Payment")?"checked":""%>> Cash Payment <br>  
                    </div>
            	</div>
  
               <div class="row form-group">
                    <div class="col-sm-5">
                        <label>Payment Entry By</label> 
                    </div>
                    <div class="col-sm-7">
                        <input type="text" name="paymentby" value="<%=name%>" class="form-control" value="<%=rs.getString("PAYMENT_BY")%>"> 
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