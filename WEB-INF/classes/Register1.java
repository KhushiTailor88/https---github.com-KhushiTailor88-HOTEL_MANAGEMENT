import java.io.*;  
import java.sql.*;  
import javax.servlet.*;  
import javax.servlet.http.*;  
  
public class Register extends HttpServlet {  

    public void doGet(HttpServletRequest request, HttpServletResponse response)  
            throws ServletException, IOException {  
        // Redirect GET request to POST
        doPost(request, response);
    }

    public void doPost(HttpServletRequest request, HttpServletResponse response)  
            throws ServletException, IOException {  
        
        response.setContentType("text/html");  
        PrintWriter out = response.getWriter();  
          
        String n = request.getParameter("userName");  
        String p = request.getParameter("userPass");  
        String e = request.getParameter("userEmail");   
        String phone = request.getParameter("userPhone");  
        String gender = request.getParameter("userGender");  
        String address = request.getParameter("userAddress");  
        String c = request.getParameter("userCountry");  
        String[] courses = request.getParameterValues("course");

        out.println("<html><body>");
        out.println("<p>"+n+p+e+phone+gender+address+c+String.join(", ", courses)+"</p>");
        out.println(n);
        out.println("<p>hello</p>");
        out.println("</body></html>");
        
        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection("jdbc:mysql://localhost:3306/db", "root", "");
            System.out.println("Database Connected Successfully!");
            
            PreparedStatement ps = con.prepareStatement(  
                "INSERT INTO registered (name, password, email, phone, gender, address, country, courses) VALUES (?, ?, ?, ?, ?, ?, ?, ?)");  
              
            ps.setString(1, n);  
            ps.setString(2, p);  
            ps.setString(3, e);  
            ps.setString(4, phone);  
            ps.setString(5, gender);  
            ps.setString(6, address);  
            ps.setString(7, c);  
            String courseList = (courses != null) ? String.join(", ", courses) : "";
            ps.setString(8, courseList);

            int i = ps.executeUpdate();  
            if (i > 0)  
                out.print("You are successfully registered...");  
              
        } catch (Exception e2) { 
            out.println("<p>Error: " + e2.getMessage() + "</p>");
            e2.printStackTrace();
        }  
          
        out.close();  
    }  
}