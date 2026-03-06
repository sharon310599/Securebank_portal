package com.securebank;
import java.io.IOException;
import java.sql.*;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/WithdrawServlet")
public class WithdrawServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {

            double amount = Double.parseDouble(request.getParameter("amount"));
            HttpSession session = request.getSession(false);
            String acc = (String) session.getAttribute("account");

            Connection con = DBConnection.getConnection();

            PreparedStatement check = con.prepareStatement(
                    "SELECT balance FROM users WHERE account_number=?");

            check.setString(1, acc);
            ResultSet rs = check.executeQuery();

            if(rs.next()){

                double currentBalance = rs.getDouble("balance");

                if(currentBalance >= amount){

                    PreparedStatement ps = con.prepareStatement(
                            "UPDATE users SET balance = balance - ? WHERE account_number=?");

                    ps.setDouble(1, amount);
                    ps.setString(2, acc);
                    ps.executeUpdate();

                    response.sendRedirect("DashboardServlet");

                }else{
                    response.getWriter().println("Insufficient Balance");
                }
            }

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}