<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Login</title>
    <link rel="stylesheet" type="text/css" href="styles/login.css">
    <script>
        function showFieldError(input, message) {
            var errorSpan = input.nextElementSibling;
            if (errorSpan && errorSpan.classList.contains('field-error')) {
                errorSpan.innerText = message;
                errorSpan.style.display = message ? 'block' : 'none';
            }
        }

        function validateNotEmpty(input) {
            if (input.value.trim() === "") {
                showFieldError(input, "Please fill out this field");
                return false;
            } else {
                showFieldError(input, "");
                return true;
            }
        }

        function validateLoginForm() {
            var valid = true;
            ["userId", "password"].forEach(function(id) {
                var input = document.getElementById(id);
                if (!validateNotEmpty(input)) valid = false;
            });
            if (!valid) {
                document.getElementById("form-error").innerText = "Enter all the details";
                document.getElementById("form-error").style.display = "block";
            } else {
                document.getElementById("form-error").innerText = "";
                document.getElementById("form-error").style.display = "none";
            }
            return valid;
        }

        window.onload = function() {
            ["userId", "password"].forEach(function(id) {
                var input = document.getElementById(id);
                input.addEventListener('blur', function() {
                    validateNotEmpty(input);
                });
            });
        };

        window.addEventListener('DOMContentLoaded', function() {
            ["userId", "password"].forEach(function(id) {
                var input = document.getElementById(id);
                input.addEventListener('focus', function() {
                    if (input.value.trim() === "") {
                        showFieldError(input, "Please fill out this field");
                    }
                });
                input.addEventListener('input', function() {
                    if (input.value.trim() !== "") {
                        showFieldError(input, "");
                    }
                });
            });
        });
    </script>
</head>
<body>
    <div class="header-container">
        <div class="blue-bar"></div>
        <div class="header-title">EXPENSE MANAGEMENT SYSTEM</div>
        <div class="blue-bar"></div>
    </div>

    <div class="center-container">
        <div class="login-form">
            <h2>Login Form</h2>
            <!-- Server-side error message -->
            <%
                String error = (String) request.getAttribute("error");
                if ("invalid".equals(error)) {
            %>
                <div class="error-message" style="display:block;">Invalid userID or password.</div>
            <%
                }
            %>
            <!-- Client-side error message -->
            <div id="form-error" class="error-message" style="display:none;"></div>
            <form action="LoginServlet" method="post" onsubmit="return validateLoginForm();">
                <label for="userId">UserId</label>
                <input type="text" id="userId" name="userId" autocomplete="off" />
                <span class="field-error"></span>

                <label for="password">Password</label>
                <input type="password" id="password" name="password" autocomplete="off" />
                <span class="field-error"></span>

                <input type="submit" value="Submit" />
            </form>
            <div class="new-user">
                New user? <a href="register.jsp">Register here</a>
            </div>
            <footer>
       <p></p>
   </footer>
        </div>
    </div>
</body>
</html>
