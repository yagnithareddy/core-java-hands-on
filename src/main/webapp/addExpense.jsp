<%@ page language="java" contentType="text/html; charset=UTF-8" pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Add Expense - Expense Management System</title>
    <link href="https://fonts.googleapis.com/css?family=Poppins:700&display=swap" rel="stylesheet">
    <link rel="stylesheet" href="styles/addExpense.css">
    <script>

        window.onload = function() {
            var today = new Date();
            var yyyy = today.getFullYear();
            var mm = String(today.getMonth() + 1).padStart(2, '0');
            var dd = String(today.getDate()).padStart(2, '0');
            var maxDate = yyyy + '-' + mm + '-' + dd;
            document.getElementById('expenseDate').setAttribute('max', maxDate);
        };
    </script>
</head>
<body>
    <div class="header">
        <div class="header-line header-line-top"></div>
        <div class="header-content">
            <h1>EXPENSE MANAGEMENT SYSTEM</h1>
        </div>
        <div class="header-line header-line-bottom"></div>
    </div>

    <div class="add-expense-page-container">
        <h2>Add New Expense</h2>
        <form class="add-form-main" action="AddExpenseServlet" method="post">
            <div class="form-row">
                <label for="expenseDate">Date</label>
                <input type="date" id="expenseDate" name="date" required>
            </div>
            <div class="form-row">
                <label for="expenseType">Type</label>
                <input type="text" id="expenseType" name="type" maxlength="50" required placeholder="e.g. Travel, Food">
            </div>
            <div class="form-row">
                <label for="expenseDesc">Description</label>
                <input type="text" id="expenseDesc" name="description" maxlength="100" required placeholder="Enter description">
            </div>
            <div class="form-row">
                <label for="expenseAmount">Amount</label>
                <input type="number" id="expenseAmount" name="amount" step="0.01" min="0" required placeholder="0.00">
            </div>
            <button type="submit" class="submit-btn">Add Expense</button>
        </form>
    </div>

    <footer>
        <p></p>
    </footer>
</body>
</html>
