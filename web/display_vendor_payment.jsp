
<%@page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Vendor Payment Details</title>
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
    
        .panelclass{
            margin-top: 20px;
            
            
        }
        .thclass{
          background-color:#1D2951 ;
          color: white;  
        }

        .btnclass{
            margin-bottom: 10px;
        }
        
        
    </style>
    
     <script>
            
            function getConfirmation(){
                var res=confirm("Are you sure to delete data?");
                
                if(res==true)
                {
                    window.location.href="display_vendor_payment.jsp";
                }
                else
                {
                    return false;
                }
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
        
    <div class="container-fluid">
       <div class="panel panel-primary panelclass">

        <div class="panel-heading text-center">
            <h3>Vendor Payment Details</h3>
        </div>

        <div class="panel-body">

            <a href="vendor_payment_entry.jsp"class="btn btn-info btnclass">
                <span class="glyphicon glyphicon-plus"></span> Add New Entry
            </a>
            

            <table class="table table-bordered text-center">

                <tr class="thclass text-center">
                    <th>Sr.No</th>
                    <th>Entry ID</th>
                    <th>Payment Date</th>
                    <th>Company Name</th>
                    <th>Company Services</th>
                    <th>Owner First Name</th>
                    <th>Owner Last Name</th>
                    <th>Payment For</th>
                    <th>Payment Mode</th>
                    <th>Payment Amount</th>
                    <th>Payment By</th>
                    <th colspan="2">Action</th>
                </tr>
                
                <%
                    try
                    {
                        Class.forName("com.mysql.jdbc.Driver");
                        
                        Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/aits_crm_db","root","");
                        Statement st=conn.createStatement();
                        
                        String sql="select*from vendor_payment_entry order by entryid asc";
                        
                        ResultSet rs=st.executeQuery(sql);
                        
                        int srno=1001;
                        while(rs.next())
                        {
                        %> 
                        
                        <tr>
                            <td><%=srno %></td>
                            <td><%=rs.getInt("ENTRYID")%></td>
                            <td><%=rs.getString("PAYMENT_DATE")%></td>
                            <td><%=rs.getString("COMPANY_NAME")%></td>
                            <td><%=rs.getString("COMPANY_SERVICES")%></td>
                            <td><%=rs.getString("OWNER_FNAME")%></td>
                            <td><%=rs.getString("OWNER_LNAME")%></td>
                            <td><%=rs.getString("PAYMENT_FOR")%></td>
                            <td><%=rs.getString("PAYMENT_MODE")%></td>
                            <td><%=rs.getString("PAYMENT_AMOUNT")%></td>
                            <td><%=rs.getString("PAYMENT_BY")%></td>
                            
                            
                            <td><a href="delete_vendorpayment_process.jsp?id=<%=rs.getInt("ENTRYID")%>" class="btn btn-info" onclick="return getConfirmation()">
                                    <span class="glyphicon glyphicon-trash"></span> DELETE
                                </a>
                             </td>
                             <td><a href="update_vendorpayment_form.jsp?id=<%=rs.getInt("ENTRYID")%>" class="btn btn-info">
                                    <span class="glyphicon glyphicon-pencil"></span> UPDATE
                                </a>
                            </td>
                            
                        </tr>
                <%
                    srno++;
                        } 
                        conn.close();
                    }
                    catch(Exception e)
                    {
                        System.out.print(e);
                    
                    }
                %> 

            </table>

        </div>

       </div>

        
    </div>  

</body>
</html>