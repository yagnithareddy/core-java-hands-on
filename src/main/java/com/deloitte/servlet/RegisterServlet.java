package com.deloitte.servlet;

import jakarta.servlet.RequestDispatcher;
import jakarta.servlet.ServletException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;
import java.io.IOException;
import java.util.Random;
import com.deloitte.dao.UserDAO;
import com.deloitte.model.User;

@WebServlet("/RegisterServlet")
public class RegisterServlet extends HttpServlet {
    protected void doPost(HttpServletRequest request, HttpServletResponse response) throws ServletException, IOException {
        String fullname = request.getParameter("fullname");
        String email = request.getParameter("email");
        String username = request.getParameter("username");
        String password = request.getParameter("password");

        Random rand = new Random();
        int randomNum = 100 + rand.nextInt(899);
        String userId = username + randomNum;

        User user = new User(userId, fullname, email, username, password);
        UserDAO userDAO = new UserDAO();

        boolean success = false;
        try {
            success = userDAO.registerUser(user);
        } catch (Exception e) {
            e.printStackTrace();
            request.setAttribute("error", "Registration failed due to a system error.");
        }

        if (success) {
            response.sendRedirect("login.jsp");
        } else {
            request.setAttribute("error", "Registration failed. Try again.");
            RequestDispatcher rd = request.getRequestDispatcher("register.jsp");
            rd.forward(request, response);
        }
    }
}
