 <%@page import="java.sql.*" %>
           
            <%
                int idx= Integer.parseInt(request.getParameter("id"));
                
                    try
                    {
                        Class.forName("com.mysql.jdbc.Driver");
                        
                        Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/aits_crm_db","root","");
                        Statement st=conn.createStatement();
                        
                        int i=st.executeUpdate("delete from newcandidate where candidateid="+idx);
                        
                        response.sendRedirect("displayCandidate.jsp");
                        
                     }
                    catch(Exception e){
                        System.out.print(e);
                    }
                %>    
   