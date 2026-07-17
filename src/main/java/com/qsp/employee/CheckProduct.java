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

@WebServlet("/checkProduct")
public class CheckProduct extends HttpServlet{
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		int id = Integer.parseInt(req.getParameter("id"));
		
		Connection connection = null;
		
		try {
			Class.forName("org.postgresql.Driver");
			connection = DriverManager.getConnection("jdbc:postgresql://localhost:5432/productinventory?user=postgres&password=root");
			PreparedStatement statement = connection.prepareStatement("select * from product where id=?");
			statement.setInt(1, id);
			
			ResultSet query = statement.executeQuery();
			HttpSession session = req.getSession();
			session.setAttribute("id", id);
			if(query.next()) {
				session.setAttribute("idFoundMessage", "Id Found");
				RequestDispatcher dispatcher = req.getRequestDispatcher("UpdateProduct.jsp");
				dispatcher.forward(req, resp);
			}else {
				session.setAttribute("invalidIdMessage", "Id Not Found");
				RequestDispatcher dispatcher = req.getRequestDispatcher("UpdateProduct.jsp");
				dispatcher.forward(req, resp);
			}
		} catch (ClassNotFoundException | SQLException e) {
			// TODO Auto-generated catch block
			e.printStackTrace();
		}
	}
}
