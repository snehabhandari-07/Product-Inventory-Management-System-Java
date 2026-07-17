package com.qsp.customer;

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

@WebServlet("/customerLogin")
public class CustomerLogin extends HttpServlet {
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		String userName = req.getParameter("username");
		String password = req.getParameter("password");
		Connection connection = null;
		try {
			Class.forName("org.postgresql.Driver");
			connection = DriverManager.getConnection("jdbc:postgresql://localhost:5432/productinventory?user=postgres&password=root");
			PreparedStatement statement = connection.prepareStatement("select * from customer where username = ? and password = ?");
			statement.setString(1, userName);
			statement.setString(2, password);
			ResultSet query = statement.executeQuery();
			if(query.next()) {
				HttpSession session = req.getSession();
				session.setAttribute("username", userName);
				session.setAttribute("password", password);
				
				RequestDispatcher dispatcher = req.getRequestDispatcher("Home.jsp");
				dispatcher.forward(req, resp);
			}else {
				HttpSession session = req.getSession();
				session.setAttribute("failLoginMeassge", "Invalid username or password");
				
				RequestDispatcher dispatcher = req.getRequestDispatcher("CustomerLogin.jsp");
				dispatcher.forward(req, resp);
			}
		} catch (Exception e) {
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
	}
}
