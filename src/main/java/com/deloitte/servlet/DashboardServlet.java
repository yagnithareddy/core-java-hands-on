package com.deloitte.servlet;

import com.deloitte.dao.ExpenseDetailDAO;
import com.deloitte.model.ExpenseDetail;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.util.List;

@WebServlet("/dashboard")
public class DashboardServlet extends HttpServlet {
    protected void doGet(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    	String userId = (String) request.getSession().getAttribute("userId");
        String sortBy = request.getParameter("sortBy");
        if (sortBy == null) sortBy = "date"; 
        try {
            List<ExpenseDetail> expenses = ExpenseDetailDAO.getAllExpenses(userId, sortBy);
            double totalAmount = ExpenseDetailDAO.getTotalAmount(userId);
            request.setAttribute("expenses", expenses);
            request.setAttribute("totalAmount", totalAmount);
        } catch (Exception e) {
            throw new ServletException(e);
        }
        RequestDispatcher rd = request.getRequestDispatcher("dashboard.jsp");
        rd.forward(request, response);
    }
}
