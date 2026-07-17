package com.qsp.customer;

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

@WebServlet("/customerRegister")
public class CustomerRegister extends HttpServlet{
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		int id = Integer.parseInt(req.getParameter("id"));
		String name = req.getParameter("name");
		long mobno = Long.parseLong(req.getParameter("mobno"));
		String email = req.getParameter("email");
		String username = req.getParameter("username");
		String password = req.getParameter("password");
		
		 Connection connection = null;
		try {
			Class.forName("org.postgresql.Driver");
			connection = DriverManager.getConnection("jdbc:postgresql://localhost:5432/productinventory?user=postgres&password=root");
			
			PreparedStatement statement = connection.prepareStatement("insert into customer values (?,?,?,?,?,?)");
			statement.setInt(1, id);
			statement.setString(2, name);
			statement.setLong(3, mobno);
			statement.setString(4, email);
			statement.setString(5, username);
			statement.setString(6, password);
			boolean execute = statement.execute();
			
			HttpSession session = req.getSession();
			session.setAttribute("customerMsg", "Registration Sucessfull");
			
			RequestDispatcher dispatcher = req.getRequestDispatcher("Customer.jsp");
			dispatcher.forward(req, resp);
			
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
