<%@ page language="java" contentType="text/html; charset=UTF-8"
    pageEncoding="UTF-8"%>
<!DOCTYPE html>
<html>
<head>
    <title>Book Request & Management System</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Icons -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">

    <!-- Google Font -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;500;700&display=swap" rel="stylesheet">

    <style>
        body {
            font-family: 'Poppins', sans-serif;
            margin: 0;
        }

        /* 🌄 Background Image */
        .hero {
            height: 100vh;
            background: url('https://images.unsplash.com/photo-1512820790803-83ca734da794') no-repeat center center/cover;
            position: relative;
        }

        /* 🔥 Overlay */
        .overlay {
            position: absolute;
            width: 100%;
            height: 100%;
            background: rgba(0,0,0,0.6);
        }

        .content {
            position: relative;
            z-index: 2;
            color: white;
            text-align: center;
            top: 50%;
            transform: translateY(-50%);
        }

        .btn-custom {
            padding: 12px 30px;
            font-size: 18px;
            border-radius: 30px;
        }

        .feature-card {
            transition: 0.3s;
            border-radius: 15px;
        }

        .feature-card:hover {
            transform: scale(1.05);
        }
    </style>
</head>

<body>

<!-- Navbar -->
<nav class="navbar navbar-dark bg-dark">
    <div class="container">
        <a class="navbar-brand fw-bold">📚 Book System</a>

        <div>
            <a href="login.jsp" class="btn btn-outline-light me-2">Login</a>
            <a href="register.jsp" class="btn btn-warning">Register</a>
        </div>
    </div>
</nav>

<!-- Hero Section -->
<div class="hero">
    <div class="overlay"></div>

    <div class="content container">
        <h1 class="display-3 fw-bold">Welcome to Book Request System</h1>
        <p class="lead mt-3">
            Search books, request new ones, and chat with admin easily.
        </p>

        <div class="mt-4">
            <a href="login.jsp" class="btn btn-light btn-custom me-3">Login</a>
            <a href="register.jsp" class="btn btn-warning btn-custom">Get Started</a>
        </div>
    </div>
</div>

<!-- Features -->
<div class="container text-center mt-5 mb-5">
    <h2 class="mb-4">✨ Features</h2>

    <div class="row">

        <div class="col-md-4">
            <div class="card feature-card p-4 shadow">
                <h3>🔍</h3>
                <h5>Search Books</h5>
                <p>Find books quickly by title, author, or category.</p>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card feature-card p-4 shadow">
                <h3>➕</h3>
                <h5>Request Books</h5>
                <p>Request books not available in the system.</p>
            </div>
        </div>

        <div class="col-md-4">
            <div class="card feature-card p-4 shadow">
                <h3>💬</h3>
                <h5>Chat Support</h5>
                <p>Communicate directly with admin anytime.</p>
            </div>
        </div>

    </div>
</div>

<!-- Footer -->
<footer class="bg-dark text-white text-center p-3">
    <p class="mb-0">© 2026 Book Request System | Developed by Vaibhav</p>
</footer>

</body>
</html>