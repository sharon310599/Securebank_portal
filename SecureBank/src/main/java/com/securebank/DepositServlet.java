package com.securebank;

import java.io.IOException;
import java.sql.*;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/DepositServlet")
public class DepositServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws IOException {

        try {

            double amount = Double.parseDouble(request.getParameter("amount"));
            HttpSession session = request.getSession();
            String acc = (String) session.getAttribute("account");

            Connection con = DBConnection.getConnection();

            PreparedStatement ps = con.prepareStatement(
                    "UPDATE users SET balance = balance + ? WHERE account_number=?");

            ps.setDouble(1, amount);
            ps.setString(2, acc);
            ps.executeUpdate();

            response.sendRedirect("DashboardServlet");

        } catch (Exception e) {
            e.printStackTrace();
        }
    }
}