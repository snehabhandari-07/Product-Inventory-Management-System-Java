package com.qsp.employee;

import java.io.IOException;
import java.sql.Connection;
import java.sql.DriverManager;
import java.sql.PreparedStatement;
import java.sql.ResultSet;
import java.sql.SQLException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/forgotEmployeePassword")
public class ForgotEmployeePassword extends HttpServlet{
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String email = req.getParameter("email");
		Connection connection = null;
		try {
			Class.forName("org.postgresql.Driver");
			connection = DriverManager.getConnection("jdbc:postgresql://localhost:5432/productinventory?user=postgres&password=root");
			PreparedStatement statement = connection.prepareStatement("select * from employee where email = ?");
			statement.setString(1, email);
			
			ResultSet query = statement.executeQuery();
			if(query.next()) {
				HttpSession session = req.getSession();
				session.setAttribute("email", email);
				
				RequestDispatcher dispatcher = req.getRequestDispatcher("NewEmployeePassword.jsp");
				dispatcher.forward(req, resp);
			}else {
				HttpSession session = req.getSession();
				session.setAttribute("invalidEmailEmployeeMessage", "Invalid Email!!!");
				
				RequestDispatcher dispatcher = req.getRequestDispatcher("ForgotEmployeePassword.jsp");
				dispatcher.forward(req, resp);
			}
		} catch (Exception e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}finally {
			try {
				connection.close();
			} catch (SQLException e) {
				// TODO Auto-generated catch block
				e.printStackTrace();
			}
		}
	}
}
