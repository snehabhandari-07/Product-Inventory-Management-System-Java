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

@WebServlet("/employeeLogin")
public class EmployeeLogin extends HttpServlet{
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String username = req.getParameter("username");
		String password = req.getParameter("password");
		Connection connection = null;
		try {
			Class.forName("org.postgresql.Driver");
			connection = DriverManager.getConnection("jdbc:postgresql://localhost:5432/productinventory?user=postgres&password=root");
			PreparedStatement statement = connection.prepareStatement("select * from employee where username=? and password=?");
			statement.setString(1, username);
			statement.setString(2, password);
			
			ResultSet query = statement.executeQuery();
			if(query.next()) {
				HttpSession session = req.getSession();
				session.setAttribute("username", username);
				session.setAttribute("password", password);
				
				RequestDispatcher dispatcher = req.getRequestDispatcher("EmployeeHome.jsp");
				dispatcher.forward(req, resp);
			}else {
				HttpSession session = req.getSession();
				session.setAttribute("employeeInvalidMessage", "Invalid Username or password");
				RequestDispatcher dispatcher = req.getRequestDispatcher("EmployeeLogin.jsp");
				dispatcher.forward(req, resp);
			}
		} catch (ClassNotFoundException | SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}
}
