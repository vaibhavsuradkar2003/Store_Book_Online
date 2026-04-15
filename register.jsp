<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Register - Book System</title>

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
            background: url('https://images.unsplash.com/photo-1495446815901-a7297e633e8d') no-repeat center center/cover;
            display: flex;
            align-items: center;
            justify-content: center;
        }

        /* 🔥 Glass Card */
        .register-card {
            backdrop-filter: blur(15px);
            background: rgba(255, 255, 255, 0.1);
            border-radius: 20px;
            padding: 35px;
            color: white;
            width: 100%;
            max-width: 450px;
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

<div class="register-card">

    <h3 class="text-center mb-3">📝 Create Account</h3>

    <!-- Messages -->
    <%
        String msg = request.getParameter("msg");
        if ("success".equals(msg)) {
    %>
        <div class="alert alert-success text-center">
            Registration Successful! Please Login.
        </div>
    <%
        } else if ("error".equals(msg)) {
    %>
        <div class="alert alert-danger text-center">
            Something went wrong. Try again!
        </div>
    <%
        }
    %>

    <!-- Form -->
    <form action="<%= request.getContextPath() %>/register" method="post">

        <div class="mb-3">
            <label>Full Name</label>
            <input type="text" name="name" class="form-control" placeholder="Enter your name" required>
        </div>

        <div class="mb-3">
            <label>Email</label>
            <input type="email" name="email" class="form-control" placeholder="Enter your email" required>
        </div>

        <div class="mb-3">
            <label>Password</label>
            <input type="password" name="password" class="form-control" placeholder="Enter password" required>
        </div>

        <div class="mb-3">
            <label>Confirm Password</label>
            <input type="password" name="confirmPassword" class="form-control" placeholder="Confirm password" required>
        </div>

        <!-- 🔒 Force user role -->
        <input type="hidden" name="role" value="user">

        <button type="submit" class="btn btn-warning w-100 btn-custom">
            Register
        </button>

    </form>

    <!-- Links -->
    <div class="text-center mt-3">
        <p>Already have an account?</p>
        <a href="login.jsp">Login</a>
    </div>

    <div class="text-center mt-2">
        <a href="index.jsp">⬅ Back to Home</a>
    </div>

</div>

</body>
</html>