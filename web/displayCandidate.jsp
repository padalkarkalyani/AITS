
<%@page import="java.sql.*" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Candidate Details</title>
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
                    window.location.href="displayCandidate.jsp";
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
            <h3>Client Details</h3>
        </div>

        <div class="panel-body">

            <a href="new_candidate_registration.jsp"class="btn btn-info btnclass">
                <span class="glyphicon glyphicon-plus"></span> Add New Candidate
            </a>
            

            <table class="table table-bordered text-center">

                <tr class="thclass text-center">
                    <th>Sr.No</th>
                    <th>Candidate ID</th>
                    <th>First Name</th>
                    <th>Last Name</th>
                    <th>Branch</th>
                    <th>Phone No</th>
                    <th>Email</th>
                    <th>Register For</th>
                    <th>Training Cost</th>
                    <th>GST Amount</th>
                    <th>Final Amount</th>
                    <th colspan="2">Action</th>
                </tr>
                
                <%
                    try
                    {
                        Class.forName("com.mysql.jdbc.Driver");
                        
                        Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/aits_crm_db","root","");
                        Statement st=conn.createStatement();
                        
                        String sql="select*from newcandidate order by candidateid asc";
                        
                        ResultSet rs=st.executeQuery(sql);
                        
                        int srno=1001;
                        while(rs.next())
                        {
                        %> 
                        
                        <tr>
                            <td><%=srno %></td>
                            <td><%=rs.getInt("CANDIDATEID")%></td>
                            <td><%=rs.getString("FNAME")%></td>
                            <td><%=rs.getString("LNAME")%></td>
                            <td><%=rs.getString("BRANCH")%></td>
                            <td><%=rs.getString("PHONENO")%></td>
                            <td><%=rs.getString("EMAIL")%></td>
                            <td><%=rs.getString("REGISTER_FOR")%></td>
                            <td><%=rs.getString("TRAINING_COST")%></td>
                            <td><%=rs.getString("GST_AMOUNT")%></td>
                            <td><%=rs.getString("FINAL_COST")%></td>
                            
                            
                            <td><a href="deleteCandidate_process.jsp?id=<%=rs.getInt("CANDIDATEID")%>" class="btn btn-info" onclick="return getConfirmation()">
                                    <span class="glyphicon glyphicon-trash"></span> DELETE
                                </a>
                             </td>
                             <td><a href="updateCandidate_form.jsp?id=<%=rs.getInt("CANDIDATEID")%>" class="btn btn-info">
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