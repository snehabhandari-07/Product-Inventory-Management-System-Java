package com.qsp.admin;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.SQLException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/newAdminPassword")
public class ResetAdminPassword extends HttpServlet{
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String newPass = req.getParameter("newPass");
		String confirmPass = req.getParameter("confirmPass");
		HttpSession session = req.getSession();
		String email = (String) session.getAttribute("email");
		Connection connection = null;
		if(newPass.equals(confirmPass)) {
			try {
				Class.forName("org.postgresql.Driver");
				connection = DriverManager.getConnection("jdbc:postgresql://localhost:5432/productinventory?user=postgres&password=root");
				PreparedStatement statement = connection.prepareStatement("update admin set password = ? where email = ?");
				statement.setString(1, newPass);
				statement.setString(2, email);
				
				int rows = statement.executeUpdate();
                if (rows > 0) {
                    session.setAttribute("resetPassMessage", "Password Changed!!");
                } else {
                    session.setAttribute("resetPassMessage", "Email not found!");
                }
				
				RequestDispatcher dispatcher = req.getRequestDispatcher("AdminLogin.jsp");
				dispatcher.forward(req, resp);
			} catch (ClassNotFoundException | SQLException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
			finally {
				try {
					connection.close();
				} catch (SQLException e) {
					// TODO Auto-generated catch block
					e.printStackTrace();
				}
			}
		}else {
            session.setAttribute("resetPassMessage", "Passwords do not match!");
            RequestDispatcher dispatcher = req.getRequestDispatcher("NewAdminPassword.jsp");
            dispatcher.forward(req, resp);
        }
	}
}
