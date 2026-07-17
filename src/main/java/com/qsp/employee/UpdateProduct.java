package com.qsp.employee;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/updateProduct")
public class UpdateProduct extends HttpServlet {
    @Override
    protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
        HttpSession session = req.getSession();
        int id = (Integer) session.getAttribute("id"); // get id from session
        String option = (String) session.getAttribute("option"); // or req.getParameter("option")

        Connection connection = null;
        try {
            Class.forName("org.postgresql.Driver");
            connection = DriverManager.getConnection(
                "jdbc:postgresql://localhost:5432/productinventory?user=postgres&password=root");

            PreparedStatement ps = null;

            if ("Name".equals(option)) {
                String name = req.getParameter("name");
                ps = connection.prepareStatement("UPDATE product SET name=? WHERE id=?");
                ps.setString(1, name);
                ps.setInt(2, id);
            } else if ("Brand".equals(option)) {
                String brand = req.getParameter("brand");
                ps = connection.prepareStatement("UPDATE product SET brand=? WHERE id=?");
                ps.setString(1, brand);
                ps.setInt(2, id);
            } else if ("Price".equals(option)) {
                String priceStr = req.getParameter("price");
                double price = Double.parseDouble(priceStr);
                ps = connection.prepareStatement("UPDATE product SET price=? WHERE id=?");
                ps.setDouble(1, price);
                ps.setInt(2, id);
            }

            int rows = ps.executeUpdate();
            if (rows > 0) {
                session.setAttribute("updateMessage", "Update successful!");
            } else {
                session.setAttribute("updateMessage", "Update failed!");
            }
            resp.sendRedirect("EmployeeHome.jsp");

        } catch (Exception e) {
            e.printStackTrace();
        } finally {
            try {
                if (connection != null) connection.close();
            } catch (SQLException e) {
                e.printStackTrace();
            }
        }
    }
}
