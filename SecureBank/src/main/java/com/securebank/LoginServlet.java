package com.securebank;

import java.io.IOException;
import java.io.PrintWriter;
import java.sql.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/LoginServlet")
public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        response.setContentType("text/html");
        PrintWriter out = response.getWriter();

        try {

            String email = request.getParameter("email");
            String password = request.getParameter("password");

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                    "SELECT * FROM users WHERE email=? AND password=?");

            ps.setString(1, email);
            ps.setString(2, password);

            ResultSet rs = ps.executeQuery();
           
            if (rs.next()) {

                HttpSession session = request.getSession();
                session.setAttribute("account", rs.getString("account_number"));
                session.setAttribute("name", rs.getString("full_name"));

                response.sendRedirect("DashboardServlet");

            } else {
                out.println("<h3>Invalid Login</h3>");
                out.println("<a href='login.jsp'>Try Again</a>");
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}