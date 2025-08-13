package com.deloitte.model;

import java.util.Date;

public class ExpenseDetail {

    private int expenseId;         
    private Date expenseDate;      
    private String expenseType;   
    private String expenseDesc;    
    private double expenseAmount;  
    private String userId;

    public ExpenseDetail() {}
    public ExpenseDetail(int expenseId, String userId, Date expenseDate, String expenseType, String expenseDesc, double expenseAmount) {
        this.expenseId = expenseId;
        this.userId = userId;
        this.expenseDate = expenseDate;
        this.expenseType = expenseType;
        this.expenseDesc = expenseDesc;
        this.expenseAmount = expenseAmount;
    }

    public ExpenseDetail(int expenseId, String userId, String expenseDateStr, String expenseType, String expenseDesc, double expenseAmount) throws java.text.ParseException {
        this.expenseId = expenseId;
        this.userId = userId;
        this.expenseDate = new java.text.SimpleDateFormat("yyyy-MM-dd").parse(expenseDateStr);
        this.expenseType = expenseType;
        this.expenseDesc = expenseDesc;
        this.expenseAmount = expenseAmount;
    }

    public int getExpenseId() { return expenseId; }
    public void setExpenseId(int expenseId) { this.expenseId = expenseId; }

    public Date getExpenseDate() { return expenseDate; }
    public void setExpenseDate(Date expenseDate) { this.expenseDate = expenseDate; }

    public String getExpenseType() { return expenseType; }
    public void setExpenseType(String expenseType) { this.expenseType = expenseType; }

    public String getExpenseDesc() { return expenseDesc; }
    public void setExpenseDesc(String expenseDesc) { this.expenseDesc = expenseDesc; }

    public double getExpenseAmount() { return expenseAmount; }
    public void setExpenseAmount(double expenseAmount) { this.expenseAmount = expenseAmount; }

    public String getUserId() { return userId; }
    public void setUserId(String userId) { this.userId = userId; }

    public int getId() { return expenseId; }
    public String getDate() {
        if (expenseDate == null) return null;
        return new java.text.SimpleDateFormat("yyyy-MM-dd").format(expenseDate);
    }
    public String getType() { return expenseType; }
    public String getDescription() { return expenseDesc; }
    public double getAmount() { return expenseAmount; }
}
