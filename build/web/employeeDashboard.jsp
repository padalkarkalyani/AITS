<!DOCTYPE html>
<html lang="en">
<head>

  <title>Employee Dashboard</title>
  <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/css/bootstrap.min.css">
  <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.5.1/jquery.min.js"></script>
  <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.4.1/js/bootstrap.min.js">
</script> 

<style type="text/css">
    body{
        background-image: url("images/emp_dashboard.jpeg");
        background-size: cover;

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
    .glasslook{
                background-color:rgba(0, 0, 0, 0.4);
                width: 100%;            
    }
    
    .mycontainer{
        margin-top:30px;
    }
    .mywell{
        background-color: rgb(39, 36, 36);
        color: cyan;
        border: none;
        cursor: pointer;
    }
    
    .dashwell{
        text-decoration: none;
        color: cyan;
    }
    .mywell a:hover{
       text-decoration: none;
       color: cyan; 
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
        <li><a href="#" class="datashift">Welcome <%=name%></a></li>
        
    </ul>
    
  <div class="glasslook">
    <div class="container mycontainer">
        
        <div class="text-center">
            <h3 style="color: white;"><strong>Employee Department</strong></h3>
        </div>
        <div class="row text-center">
            <div class="col-sm-3">
                <div class="well mywell"><a href="newEnquiryForm.jsp" class="dashwell">New Enquiry</a></div>
            </div>
            <div class="col-sm-3">
                <div class="well mywell"><a href="displayEnquiry.jsp" class="dashwell">Display All Enquiry</a></div>
            </div>
            <div class="col-sm-3">
                <div class="well mywell"><a href="display_FollowUpEnquiries.jsp" class="dashwell">Display Follow-up</a></div>
            </div>
            <div class="col-sm-3">
                <div class="well mywell"><a href="display_LeadEnquiries.jsp" class="dashwell">Display Lead</a></div>
            </div>

        </div><!--end of 1st row-->

        <div class="row text-center">
            <div class="col-sm-3">
                <div class="well mywell"><a href="new_candidate_registration.jsp" class="dashwell">New Candidate Registration</a></div>
            </div>
            <div class="col-sm-3">
                <div class="well mywell"><a href="new_employee_registration.jsp" class="dashwell">New Employee Registration</a></div>
            </div>
            <div class="col-sm-3">
                <div class="well mywell"><a href="new_client_registration.jsp" class="dashwell">New Client Registration</a></div>
            </div>
            <div class="col-sm-3">
                <div class="well mywell"><a href="new_vendor_registration.jsp" class="dashwell">New Vendor Registration</a></div>
            </div>

        </div><!--end of 2nd row-->

        <div class="row text-center">
            <div class="col-sm-3">
                <div class="well mywell"><a href="displayCandidate.jsp" class="dashwell">Registered Candidate</a></div>
            </div>
            <div class="col-sm-3">
                <div class="well mywell"><a href="displayEmployee.jsp" class="dashwell">Registered Employee</a></div>
            </div>
            <div class="col-sm-3">
                <div class="well mywell"><a href="displayClient.jsp" class="dashwell">Registered Client</a></div>
            </div>
            <div class="col-sm-3">
                <div class="well mywell"><a href="displayVendor.jsp" class="dashwell">Registered Vendor</a></div>
            </div>

        </div><!--end of 3rd row-->

        <div class="text-center">
            <h3 style="color: white;"><strong>Account & Finance Department</strong></h3>
        </div>

        <div class="row text-center">
            <div class="col-sm-3">
                <div class="well mywell"><a href="petty_cash_entry.jsp" class="dashwell">New Petty Cash Entry</a></div>
            </div>
            <div class="col-sm-3">
                <div class="well mywell"><a href="client_payment_entry.jsp" class="dashwell">Client Payment Entry</a></div>
            </div>
            <div class="col-sm-3">
                <div class="well mywell"><a href="vendor_payment_entry.jsp" class="dashwell">Vendor Payment Entry</a></div>
            </div>
            <div class="col-sm-3">
                <div class="well mywell"><a href="employee_payment_entry.jsp" class="dashwell">Employee Payment Entry</a></div>
            </div>

        </div><!--end of 4th row-->
        <div class="row text-center">
            <div class="col-sm-3">
                <div class="well mywell"><a href="display_petty_cash.jsp" class="dashwell">Display Petty Cash</a></div>
            </div>
            <div class="col-sm-3">
                <div class="well mywell"><a href="display_client_payment.jsp" class="dashwell">Display Client Payment</a></div>
            </div>
            <div class="col-sm-3">
                <div class="well mywell"><a href="display_vendor_payment.jsp" class="dashwell">Display Vendor Payment</a></div>
            </div>
            <div class="col-sm-3">
                <div class="well mywell"><a href="display_employee_payment.jsp" class="dashwell">Display Employee Payment</a></div>
            </div>

        </div><!--end of 5th row-->
    
    </div><!--end of container-->
</div>
</body>
</html>