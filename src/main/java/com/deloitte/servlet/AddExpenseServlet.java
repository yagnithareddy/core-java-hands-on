package com.deloitte.servlet;

import com.deloitte.dao.ExpenseDetailDAO;
import com.deloitte.model.ExpenseDetail;

import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

import java.io.IOException;
import java.text.SimpleDateFormat;
import java.util.Date;

@WebServlet("/AddExpenseServlet")
public class AddExpenseServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        try {
            String userId = (String) request.getSession().getAttribute("userId");
            String dateStr = request.getParameter("date");
            String type = request.getParameter("type");
            String desc = request.getParameter("description");
            double amount = Double.parseDouble(request.getParameter("amount"));
            Date date = new SimpleDateFormat("yyyy-MM-dd").parse(dateStr);

            ExpenseDetail expense = new ExpenseDetail(0, userId, date, type, desc, amount);
            ExpenseDetailDAO.addExpense(expense);
            response.sendRedirect("dashboard");
        } catch (Exception e) {
            throw new ServletException(e);
        }
    }
}
