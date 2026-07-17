package com.qsp.employee;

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

@WebServlet("/addProduct")
public class AddProduct extends HttpServlet{
	@Override
	protected void doPost(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		int id = Integer.parseInt(req.getParameter("id"));
		String name = req.getParameter("name");
		String brand = req.getParameter("brand");
		double price = Double.parseDouble(req.getParameter("price"));
		int quantity = Integer.parseInt(req.getParameter("quantity"));
		Connection connection = null;
		try {
			Class.forName("org.postgresql.Driver");
			connection = DriverManager.getConnection("jdbc:postgresql://localhost:5432/productinventory?user=postgres&password=root");
			PreparedStatement statement = connection.prepareStatement("insert into product values (?,?,?,?,?)");
			statement.setInt(1, id);
			statement.setString(2, name);
			statement.setString(3, brand);
			statement.setDouble(4, price);
			statement.setInt(5, quantity);
			HttpSession session = req.getSession();
			int update = statement.executeUpdate();
			if(update > 0) {
				session.setAttribute("addProductMessage", "Product Added");
				RequestDispatcher dispatcher = req.getRequestDispatcher("AddProduct.jsp");
				dispatcher.forward(req, resp);
			}else {
				session.setAttribute("addProductMessage", "Product Not Added! Try Again");
				RequestDispatcher dispatcher = req.getRequestDispatcher("AddProduct.jsp");
				dispatcher.forward(req, resp);
			}
			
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
	}
}
