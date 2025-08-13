package com.deloitte.servlet;

import com.deloitte.dao.ExpenseDetailDAO;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;

@WebServlet("/DeleteExpenseServlet")
public class DeleteExpenseServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
    	 int expenseId = Integer.parseInt(request.getParameter("id"));
         try {
             ExpenseDetailDAO.deleteExpense(expenseId);
             response.sendRedirect("dashboard");
         } catch (Exception e) {
             throw new ServletException(e);
         }
     }
}
