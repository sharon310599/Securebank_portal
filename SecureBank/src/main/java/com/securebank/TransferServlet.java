package com.securebank;
import java.io.IOException;
import java.sql.*;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

@WebServlet("/TransferServlet")
public class TransferServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {

        try {

            String receiver = request.getParameter("receiver");
            double amount = Double.parseDouble(request.getParameter("amount"));

            HttpSession session = request.getSession(false);
            String sender = (String) session.getAttribute("account");

            Connection con = DBConnection.getConnection();
            con.setAutoCommit(false);

            PreparedStatement check = con.prepareStatement(
                    "SELECT balance FROM users WHERE account_number=?");
            check.setString(1, sender);
            ResultSet rs = check.executeQuery();

            if(rs.next()){

                double balance = rs.getDouble("balance");

                if(balance >= amount){

                    PreparedStatement deduct = con.prepareStatement(
                            "UPDATE users SET balance = balance - ? WHERE account_number=?");
                    deduct.setDouble(1, amount);
                    deduct.setString(2, sender);
                    deduct.executeUpdate();

                    PreparedStatement add = con.prepareStatement(
                            "UPDATE users SET balance = balance + ? WHERE account_number=?");
                    add.setDouble(1, amount);
                    add.setString(2, receiver);
                    add.executeUpdate();

                    PreparedStatement txn = con.prepareStatement(
                            "INSERT INTO transactions(sender_account,receiver_account,amount,txn_type) VALUES(?,?,?,?)");

                    txn.setString(1, sender);
                    txn.setString(2, receiver);
                    txn.setDouble(3, amount);
                    txn.setString(4, "TRANSFER");
                    txn.executeUpdate();

                    con.commit();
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
