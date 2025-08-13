<%@ page contentType="text/html; charset=UTF-8" language="java" %>
<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Register</title>
    <link rel="stylesheet" type="text/css" href="styles/register.css">
    <script>
        function validateRegisterForm() {
            var fullName = document.getElementById("fullname").value.trim();
            var username = document.getElementById("username").value.trim();
            var email = document.getElementById("email").value.trim();
            var password = document.getElementById("password").value;
            var confirmPassword = document.getElementById("confirm-password").value;
            var errorDiv = document.getElementById("form-error");

            if (fullName === "" || username === "" || email === "" || password === "" || confirmPassword === "") {
                errorDiv.innerText = "Enter all the details";
                errorDiv.style.display = "block";
                return false;
            }

            var alphaRegex = /^[A-Za-z\s]+$/;
            if (!alphaRegex.test(username)) {
                alert("Enter an alphabetic username (letters only).");
                document.getElementById("username").focus();
                return false;
            }
            if (!alphaRegex.test(fullName)) {
                alert("Enter an alphabetic full name (letters only).");
                document.getElementById("fullname").focus();
                return false;
            }

            var requirements = [];
            if (password.length < 12) requirements.push("at least 12 characters");
            if (!/[A-Z]/.test(password)) requirements.push("an uppercase letter");
            if (!/[a-z]/.test(password)) requirements.push("a lowercase letter");
            if (!/[0-9]/.test(password)) requirements.push("a digit");
            if (!/[!@#$%^&*(),.?\":{}|<>]/.test(password)) requirements.push("a special character");

            if (requirements.length > 0) {
                errorDiv.innerText = "Password must contain " + requirements.join(", ");
                errorDiv.style.display = "block";
                return false;
            }

            if (password !== confirmPassword) {
                errorDiv.innerText = "Passwords do not match";
                errorDiv.style.display = "block";
                return false;
            }

            errorDiv.innerText = "";
            errorDiv.style.display = "none";
            return true;
        }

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

        window.addEventListener('DOMContentLoaded', function() {
            ["fullname", "username", "email", "password", "confirm-password"].forEach(function(id) {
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

                input.addEventListener('blur', function() {
                    validateNotEmpty(input);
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
        <div class="register-form">
            <h2>Register Form</h2>
            <!-- Success message block -->
            <%
                String success = request.getParameter("success");
                String username = request.getParameter("username");
                if ("true".equals(success) && username != null && !username.isEmpty()) {
            %>
                <div class="success-message">
                    Registered successfully. Welcome, <%= username %>!
                </div>
            <%
                }
            %>
            <div id="form-error" class="error-message"></div>
            <form action="RegisterServlet" method="post" onsubmit="return validateRegisterForm();">
                <label for="fullname">Full Name</label>
                <input type="text" id="fullname" name="fullname" />
                <span class="field-error"></span>

                <label for="email">Email</label>
                <input type="email" id="email" name="email" />
                <span class="field-error"></span>

                <label for="username">Username</label>
                <input type="text" id="username" name="username" />
                <span class="field-error"></span>

                <label for="password">Password</label>
                <input type="password" id="password" name="password" />
                <span class="field-error"></span>

                <label for="confirm-password">Confirm Password</label>
                <input type="password" id="confirm-password" name="confirm-password" />
                <span class="field-error"></span>

                <input type="submit" value="Register" />
            </form>
            <div class="existing-user">
                <a href="login.jsp">Login here</a>
            </div>
            <footer>
                <p></p>
            </footer>
        </div>
    </div>
</body>
</html>
