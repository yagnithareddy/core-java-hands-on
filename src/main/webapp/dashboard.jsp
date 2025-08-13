<%@ page import="java.util.*,com.deloitte.model.ExpenseDetail" %>
<!DOCTYPE html>
<html>
<head>
   <title>Expense Management System</title>
   <link href="https://fonts.googleapis.com/css?family=Poppins:700&display=swap" rel="stylesheet">
   <link rel="stylesheet" href="styles/dashboard.css">
</head>
<body>
   <div class="header">
       <div class="header-line header-line-top"></div>
       <div class="header-content">
           <h1>EXPENSE MANAGEMENT SYSTEM</h1>
       </div>
       <div class="header-line header-line-bottom"></div>
   </div>

   <div class="user-info-bar">
       <span>Hi, <%= session.getAttribute("userId") %></span>
       <a href="LogoutServlet">Logout</a>
   </div>
   <div class="login-timestamp">
       Login at: <%= session.getAttribute("loginTimestamp") %>
   </div>

   <div class="content">
       <div class="center-box">
           <h2>Expenses Details</h2>
           <div class="table-container">
               <table>
                   <tr>
                       <th class="col-date">Expense Date</th>
                       <th class="col-type">Type</th>
                       <th class="col-desc">Description</th>
                       <th class="col-amount">Amount</th>
                       <th class="col-action">Action</th>
                   </tr>
                   <%
                       List<ExpenseDetail> expenses = (List<ExpenseDetail>) request.getAttribute("expenses");
                       if (expenses != null && !expenses.isEmpty()) {
                           for (ExpenseDetail expense : expenses) {
                   %>
                   <tr>
                       <td class="col-date"><%= new java.text.SimpleDateFormat("dd-MM-yyyy").format(expense.getExpenseDate()) %></td>
                       <td class="col-type"><%= expense.getExpenseType() %></td>
                       <td class="col-desc"><%= expense.getExpenseDesc() %></td>
                       <td class="col-amount"><%= expense.getExpenseAmount() %></td>
                       <td class="col-action">
                           <form action="DeleteExpenseServlet" method="post" style="display:inline;">
                               <input type="hidden" name="id" value="<%= expense.getExpenseId() %>">
                               <button type="submit" class="delete-btn">Delete</button>
                           </form>
                       </td>
                   </tr>
                   <%
                           }
                       } else {
                   %>
                   <tr><td colspan="5" style="text-align:center;">No expenses found.</td></tr>
                   <% } %>
               </table>
           </div>
           <div class="total">
               Total Amount = $<%= request.getAttribute("totalAmount") %>
           </div>
           <div class="actions-row">
               <form class="sort-by" method="get" action="dashboard">
                   <label for="sortBy"><b>SORT BY:</b></label>
                   <select id="sortBy" name="sortBy" onchange="this.form.submit()">
                       <option value="type" <%= "type".equals(request.getParameter("sortBy")) ? "selected" : "" %>>Expense Type</option>
                       <option value="amount" <%= "amount".equals(request.getParameter("sortBy")) ? "selected" : "" %>>Expense Amount</option>
                       <option value="date" <%= "date".equals(request.getParameter("sortBy")) ? "selected" : "" %>>Expense Date</option>
                   </select>
               </form>
               <form class="add-expense-form" action="addExpense.jsp" method="get">
                   <button type="submit" class="add-expense-btn">Add Expense</button>
               </form>
           </div>
       </div>
   </div>

   <footer>
       <p></p>
   </footer>
</body>
</html>
