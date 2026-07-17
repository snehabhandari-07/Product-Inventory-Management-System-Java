package com.qsp.employee;

import java.io.IOException;

import javax.servlet.RequestDispatcher;
import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.HttpServlet;
import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpServletResponse;
import javax.servlet.http.HttpSession;

@WebServlet("/employeeLogout")
public class EmployeeLogout extends HttpServlet{
	@Override
	protected void doGet(HttpServletRequest req, HttpServletResponse resp) throws ServletException, IOException {
		HttpSession session = req.getSession();
		session.invalidate();
		HttpSession session2 = req.getSession();
		session2.setAttribute("logoutMessage", "Logout successfull");		
		RequestDispatcher dispatcher = req.getRequestDispatcher("EmployeeLogin.jsp");
		dispatcher.forward(req, resp);
	}
	
}
