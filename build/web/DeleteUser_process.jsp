 <%@page import="java.sql.*" %>
           
            <%
                int uid= Integer.parseInt(request.getParameter("uid"));
                
                    try
                    {
                        Class.forName("com.mysql.jdbc.Driver");
                        
                        Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/aits_crm_db","root","");
                        Statement st=conn.createStatement();
                        
                        int i=st.executeUpdate("delete from users where userid="+uid);
                        
                        response.sendRedirect("DisplayUsers.jsp");
                        
                     }
                    catch(Exception e){
                        System.out.print(e);
                    }
                %>    
   