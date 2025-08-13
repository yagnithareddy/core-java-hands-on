package com.deloitte.dao;

import com.deloitte.model.ExpenseDetail;
import com.deloitte.util.DBUtil;
import java.sql.*;
import java.util.*;

public class ExpenseDetailDAO {

    public static void addExpense(ExpenseDetail expense) throws Exception {
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement(
                "INSERT INTO expense_details (user_id, expense_date, expense_type, expense_desc, expense_amount) VALUES (?, ?, ?, ?, ?)")) {
            ps.setString(1, expense.getUserId());
            ps.setDate(2, new java.sql.Date(expense.getExpenseDate().getTime()));
            ps.setString(3, expense.getExpenseType());
            ps.setString(4, expense.getExpenseDesc());
            ps.setDouble(5, expense.getExpenseAmount());
            ps.executeUpdate();
        }
    }

    public static void deleteExpense(int expenseId) throws Exception {
        String sql = "DELETE FROM expense_details WHERE expense_id = ?";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setInt(1, expenseId);
            ps.executeUpdate();
        }
    }

    public static List<ExpenseDetail> getAllExpenses(String userId, String sortBy) throws Exception {
        List<ExpenseDetail> list = new ArrayList<>();
        String orderBy = "expense_date";
        if ("type".equals(sortBy)) orderBy = "expense_type";
        else if ("amount".equals(sortBy)) orderBy = "expense_amount";
        else if ("date".equals(sortBy)) orderBy = "expense_date";

        String sql = "SELECT * FROM expense_details WHERE user_id = ? ORDER BY " + orderBy + " ASC";
        try (Connection conn = DBUtil.getConnection();
             PreparedStatement ps = conn.prepareStatement(sql)) {
            ps.setString(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                while (rs.next()) {
                    ExpenseDetail expense = new ExpenseDetail(
                        rs.getInt("expense_id"),
                        rs.getString("user_id"),
                        rs.getDate("expense_date"),
                        rs.getString("expense_type"),
                        rs.getString("expense_desc"),
                        rs.getDouble("expense_amount")
                    );
                    list.add(expense);
                }
            }
        }
        return list;
    }

    public static double getTotalAmount(String userId) throws Exception {
        try (Connection con = DBUtil.getConnection();
             PreparedStatement ps = con.prepareStatement("SELECT SUM(expense_amount) FROM expense_details WHERE user_id=?")) {
            ps.setString(1, userId);
            try (ResultSet rs = ps.executeQuery()) {
                if (rs.next()) return rs.getDouble(1);
            }
        }
        return 0;
    }
}
