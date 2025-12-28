package servlet;

import java.io.IOException;
import java.sql.*;
import java.util.*;
import jakarta.servlet.*;
import jakarta.servlet.http.*;

public class ShowAllServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        List<String[]> students = new ArrayList<>();

        try {
            Class.forName("com.mysql.cj.jdbc.Driver");
            Connection con = DriverManager.getConnection(
                    "jdbc:mysql://localhost:3306/student_db", "root", "password");

            Statement st = con.createStatement();
            ResultSet rs = st.executeQuery("SELECT name, email, year FROM students");

            while (rs.next()) {
                students.add(new String[]{
                        rs.getString("name"),
                        rs.getString("email"),
                        rs.getInt("year") + ""
                });
            }

            con.close();

            request.setAttribute("students", students);
            RequestDispatcher rd = request.getRequestDispatcher("showall.jsp");
            rd.forward(request, response);

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}