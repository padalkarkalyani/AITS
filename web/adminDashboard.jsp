<!DOCTYPE html>
<html lang="en">
<head>
    <title>Admin Dashboard</title>
    <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/css/bootstrap.min.css">
    <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
    <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/js/bootstrap.min.js"></script> 

<style type="text/css">
    body{
        background-image: url("images/admindashboard.jpg");
        background-size: cover;

    }
    .glasslook{
                background-color:rgba(0, 0, 0, 0.4);
                margin-top: 90px;
                width: 100%;
               
                
    }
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
        
    .title{
           color: white;
           margin-bottom: 20px;
        }   
        
    .mycontainer{
        margin-top: 50px;
    }
    .mywell{
        background: linear-gradient(to left, skyblue,rgba(0, 0, 0, 0));
        color: white;
        border: none;
        border-radius: 0%;
        font-size: 18px;
        font-weight: bold;
    }
    
    .dashwell{
        text-decoration: none;
        color: white;
    }
    .mywell a:hover{
       text-decoration: none;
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
        <li><a class="datashift">Welcome Admin</a></li>
    </ul>
    
    
    <div class="glasslook">
    <div class="container">
        
        <div class="text-center">
            <h3 class="title"><strong>Admin Department</strong></h3>
        </div>
        <div class="row text-center">
            <div class="col-sm-3">
                <div class="well mywell"><a href="CreateUser.jsp" class="dashwell">Create User</a></div>
            </div>
            <div class="col-sm-3">
                <div class="well mywell"><a href="DisplayUsers.jsp" class="dashwell">Display User</a></div>
            </div>
            <div class="col-sm-3">
                <div class="well mywell"><a href="Updateusers.jsp" class="dashwell">Update User</a></div>
            </div>
            <div class="col-sm-3">
                <div class="well mywell"><a href="Deleteusers.jsp" class="dashwell">Delete User</a></div>
            </div>

        </div><!--end of 1st row-->

        <div class="row text-center">
            <div class="col-sm-3">
                <div class="well mywell"><a href="A_display_employee.jsp" class="dashwell">Registered Employee</a></a></div>
            </div>
            <div class="col-sm-3">
                <div class="well mywell"><a href="A_display_client.jsp" class="dashwell">Registered Client</a></div>
            </div>
            <div class="col-sm-3">
                <div class="well mywell"><a href="A_display_vendor.jsp" class="dashwell">Registered Vendor</div>
            </div>
            <div class="col-sm-3">
                <div class="well mywell"><a href="A_display_pettycash.jsp" class="dashwell">Display Petty Cash</div>
            </div>

        </div><!--end of 2nd row-->

        <div class="row text-center">
            <div class="col-sm-3">
                <div class="well mywell"><a href="A_display_client_payment.jsp" class="dashwell">Client Payment</a></div>
            </div>
            <div class="col-sm-3">
                <div class="well mywell"><a href="A_display_vendor_payment.jsp" class="dashwell">Vendor Payment</a></div>
            </div>
            <div class="col-sm-3">
                <div class="well mywell"><a href="A_display_employee_payment.jsp" class="dashwell">Employee Payment</a></div>
            </div>
            <div class="col-sm-3">
                <div class="well mywell"><a href="#" class="dashwell">Ledger Book</a></div>
            </div>

        </div><!--end of 3rd row-->

    
    </div><!--end of container-->
</div>
</body>
</html>