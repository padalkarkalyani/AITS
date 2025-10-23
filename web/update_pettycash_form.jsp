<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Update Petty Cash</title>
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
        
        .panelclass{
            margin-top: 20px;
            border: 1px solid #80ff80;
        }
        
        .panel-title{
           background-color:#ccffcc; 
           color:#00334d;
           
        }

        .formclass{
            background: transparent;
            width:60%;
            margin-top: -1.4%;
            margin-left: 20%;
            padding: 30px;
            background:linear-gradient(to bottom,#0077b3,#00334d);
            color: white;
            border-radius: 0px 0px 10px 10px;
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
    
    function final_bill()
    {
        var product_rate=document.f1.productrate.value;
        var product_qty=document.f1.productqty.value;
        
        var bill = product_rate * product_qty;
        
        document.f1.productbill.value=bill;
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
                        
                        String sql="select * from petty_cash_entry where entryid="+id;
                        
                        ResultSet rs=st.executeQuery(sql);
                        
                        
                        while(rs.next())
                        {
                        %> 
            <div class="container">       
                <div class="panel panelclass">
               
                    <div class="panel-heading text-center panel-title">
                            <h3><strong>Petty Cash Entry</strong></h3>
                    </div>
                        
            	<div class="panel-body">
                    
                <form name="f1" class="formclass" method="post" action="update_Pettycash_process.jsp">
                
                <input type="hidden" name="entryid" value="<%=rs.getString("ENTRYID")%>">    
                    
            	<div class="form-group">
            		<input type="date"  placeholder="dd-mm-yyyy" name="pettycash_date" class="form-control" value="<%=rs.getString("PETTY_CASH_DATE")%>">
            	</div>

            	<div class="form-group">
            		<input type="text"  placeholder="Department name" name="deptname" class="form-control" value="<%=rs.getString("DEPT_NAME")%>">
            	</div>

            	<div class="form-group">

            		<input type="text" placeholder="Product Name" name="productname" class="form-control" value="<%=rs.getString("PRODUCT_NAME")%>">
            		
            	</div>

            	<div class="form-group">

                    <input type="number" placeholder="Product Rate" name="productrate" class="form-control" onkeyup="final_bill()" value="<%=rs.getString("PRODUCT_RATE")%>">
            		
            	</div>
                
                <div class="form-group">

            		<input type="number" placeholder="Product Quantity" name="productqty" class="form-control" onkeyup="final_bill()" value="<%=rs.getString("PRODUCT_QTY")%>" >
            		
            	</div>
                
                <div class="form-group">

            		<input type="number" placeholder="Product Bill" name="productbill" class="form-control" value="<%=rs.getString("PRODUCT_BILL")%>"readonly >
            		
            	</div>
                    
                <div class="form-group">

            		<input type="text" placeholder="Mention Employee Name" name="empname" class="form-control" value="<%=rs.getString("EMP_NAME")%>">
            		
            	</div>    

                <div class="form-group">

            		<input type="text" placeholder="Description of Need" name="need" class="form-control" value="<%=rs.getString("NEED")%>">
            		
            	</div>    
                
            	<button type="submit" class="btn_1 btn-info "> Update </button>
            	<button type="reset" class="btn_2 btn-info "> Reset </button>
                
                
            </form>
        </div>
    </div>
</div>                        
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