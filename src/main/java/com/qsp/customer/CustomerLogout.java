package com.qsp.customer;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/logout")
public class CustomerLogout extends HttpServlet{
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		HttpSession session = req.getSession();
		session.invalidate();
		HttpSession session2 = req.getSession();
		session2.setAttribute("logoutMessage", "Logout successfull");		
		RequestDispatcher dispatcher = req.getRequestDispatcher("CustomerLogin.jsp");
		dispatcher.forward(req, resp);
	}
	
}
