<html>
    <body>
        <%@page import="java.sql.*" %>
        
        <% 
            int id= Integer.parseInt(request.getParameter("entryid")); //hidden candidateid
            
            String pettycash_date=request.getParameter("pettycash_date");
            String deptname=request.getParameter("deptname");
            
            String productname=request.getParameter("productname");
            String productrate=request.getParameter("productrate");
            
            String productqty=request.getParameter("productqty");
            String productbill=request.getParameter("productbill");
            
            String empname=request.getParameter("empname");
            String need=request.getParameter("need");
            
            
            try
            {
            Class.forName("com.mysql.jdbc.Driver");
            
            Connection conn=DriverManager.getConnection("jdbc:mysql://localhost:3306/aits_crm_db","root","");
            
                Statement st=conn.createStatement();
                
                String sql="update petty_cash_entry set PETTY_CASH_DATE='"+pettycash_date+"',DEPT_NAME='"+deptname+"',PRODUCT_NAME='"+productname+"',PRODUCT_RATE='"+productrate+"',PRODUCT_QTY='"+productqty+"',PRODUCT_BILL='"+productbill+"',EMP_NAME='"+empname+"',NEED='"+need+"' where entryid="+id;
                
                int i=st.executeUpdate(sql);
                response.sendRedirect("A_display_pettycash.jsp");
            }
            catch(Exception e){
                System.out.println(e);
            }
            
        %>
    </body>
</html>