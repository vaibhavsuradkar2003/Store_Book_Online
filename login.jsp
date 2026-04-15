<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Login - Book System</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Icons -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">

    <!-- Google Font -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;500;700&display=swap" rel="stylesheet">

    <style>
        body {
            font-family: 'Poppins', sans-serif;
            height: 100vh;
            margin: 0;
            background: url('https://images.unsplash.com/photo-1524995997946-a1c2e315a42f') no-repeat center center/cover;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        /* 🔥 Glass Effect Card */
        .login-card {
            backdrop-filter: blur(15px);
            background: rgba(255, 255, 255, 0.1);
            border-radius: 20px;
            padding: 40px;
            color: white;
            width: 100%;
            max-width: 400px;
            box-shadow: 0 10px 30px rgba(0,0,0,0.3);
        }

        .form-control {
            border-radius: 10px;
            background: rgba(255,255,255,0.2);
            border: none;
            color: white;
        }

        .form-control::placeholder {
            color: #ddd;
        }

        .form-control:focus {
            box-shadow: none;
            border: 1px solid #fff;
            background: rgba(255,255,255,0.3);
        }

        .btn-custom {
            border-radius: 25px;
            font-size: 18px;
        }

        a {
            color: #ffc107;
        }
    </style>
</head>

<body>

<div class="login-card">

    <h3 class="text-center mb-4">🔐 Login</h3>

    <!-- ❌ Error Message -->
    <%
        String error = request.getParameter("error");
        if ("invalid".equals(error)) {
    %>
        <div class="alert alert-danger text-center">
            Invalid Email or Password!
        </div>
    <%
        }
    %>

    <!-- Login Form -->
    <form action="<%= request.getContextPath() %>/login" method="post">

        <div class="mb-3">
            <label>Email</label>
            <div class="input-group">
                <span class="input-group-text bg-transparent border-0 text-white">
                    <i class="fa fa-envelope"></i>
                </span>
                <input type="email" name="email" class="form-control" placeholder="Enter Email" required>
            </div>
        </div>

        <div class="mb-3">
            <label>Password</label>
            <div class="input-group">
                <span class="input-group-text bg-transparent border-0 text-white">
                    <i class="fa fa-lock"></i>
                </span>
                <input type="password" name="password" class="form-control" placeholder="Enter Password" required>
            </div>
        </div>

        <button type="submit" class="btn btn-warning w-100 btn-custom">
            Login
        </button>

    </form>

    <!-- Links -->
    <div class="text-center mt-3">
        <p>Don't have an account?</p>
        <a href="register.jsp">Register</a>
    </div>

    <div class="text-center mt-2">
        <a href="index.jsp">⬅ Back to Home</a>
    </div>

</div>

</body>
</html>