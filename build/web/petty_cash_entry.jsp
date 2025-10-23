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


       <div class="container mycontainer">
           
           <div class="panel panelclass">
               
               <div class="panel-heading text-center panel-title">
                   <h3><strong>Petty Cash Entry</strong></h3>
                </div>
               
                <div class="panel-body">
                    
                <form name="f1" class="formclass" method="post" action="addPetty_Cash_Entry.jsp">

            	<div class="form-group">
            		<input type="date"  placeholder="dd-mm-yyyy" name="pettycash_date" class="form-control">
            	</div>

            	<div class="form-group">
            		<input type="text"  placeholder="Department name" name="deptname" class="form-control">
            	</div>

            	<div class="form-group">

            		<input type="text" placeholder="Product Name" name="productname" class="form-control" >
            		
            	</div>

            	<div class="form-group">

                    <input type="number" placeholder="Product Rate" name="productrate" class="form-control" onkeyup="final_bill()" >
            		
            	</div>
                
                <div class="form-group">

            		<input type="number" placeholder="Product Quantity" name="productqty" class="form-control" onkeyup="final_bill()" >
            		
            	</div>
                
                <div class="form-group">

            		<input type="number" placeholder="Product Bill" name="productbill" class="form-control" >
            		
            	</div>
                    
                <div class="form-group">

            		<input type="text" placeholder="Mention Employee Name" name="empname" class="form-control" >
            		
            	</div>    

                <div class="form-group">

            		<input type="text" placeholder="Description of Need" name="need" class="form-control" >
            		
            	</div>    
                
            	<button type="submit" class="btn_1 btn-info "> Submit </button>
            	<button type="reset" class="btn_2 btn-info "> Reset </button>
                
                
            </form>
       </div>
           
               
       </div>
    </div>       
       
</body>
</html>