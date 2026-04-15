<%@ page contentType="text/html;charset=UTF-8" pageEncoding="UTF-8" %>
<%@ page import="java.util.*, dao.MessageDAO, model.Message, model.User" %>

<%
    if (session.getAttribute("user") == null) {
        response.sendRedirect("../login.jsp");
        return;
    }

    User user = (User) session.getAttribute("user");

    int adminId = 1; // Admin ID

    List<Message> messages = MessageDAO.getMessages(user.getId(), adminId);
%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>User Chat</title>

    <!-- Bootstrap -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet">

    <!-- Icons -->
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.5.0/css/all.min.css" rel="stylesheet">

    <!-- Font -->
    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;500;700&display=swap" rel="stylesheet">

    <style>
        body {
            font-family: 'Poppins', sans-serif;
            background: url('https://images.unsplash.com/photo-1522202176988-66273c2fd55f') no-repeat center center/cover;
        }

        .overlay {
            position: fixed;
            width: 100%;
            height: 100%;
            background: rgba(0,0,0,0.7);
            z-index: -1;
        }

        .sidebar {
            height: 100vh;
            background: rgba(0,0,0,0.85);
            padding: 20px;
        }

        .sidebar a {
            color: #ddd;
            display: block;
            padding: 10px;
            margin: 8px 0;
            text-decoration: none;
            border-radius: 10px;
        }

        .sidebar a:hover {
            background: #0dcaf0;
            color: black;
        }

        .chat-container {
            background: rgba(255,255,255,0.1);
            backdrop-filter: blur(10px);
            border-radius: 20px;
            height: 80vh;
            display: flex;
            flex-direction: column;
        }

        .messages {
            flex: 1;
            padding: 15px;
            overflow-y: auto;
        }

        .msg-user {
            text-align: right;
            margin: 10px;
        }

        .msg-admin {
            text-align: left;
            margin: 10px;
        }

        .bubble {
            display: inline-block;
            padding: 10px 15px;
            border-radius: 15px;
            max-width: 60%;
        }

        .user-bubble {
            background: #0dcaf0;
            color: white;
        }

        .admin-bubble {
            background: #ffc107;
            color: black;
        }

        .input-box {
            padding: 10px;
            border-top: 1px solid rgba(255,255,255,0.2);
        }
    </style>
</head>

<body>

<div class="overlay"></div>

<div class="container-fluid">
    <div class="row">

        <!-- Sidebar -->
        <div class="col-md-2 sidebar">
            <h4 class="text-white text-center">User</h4>

            <a href="dashboard.jsp"><i class="fa fa-home"></i> Dashboard</a>
            <a href="search.jsp"><i class="fa fa-search"></i> Search Book</a>
            <a href="add_request.jsp"><i class="fa fa-plus"></i> Add Request</a>
            <a href="my_requests.jsp"><i class="fa fa-list"></i> My Requests</a>
            <a href="chat.jsp"><i class="fa fa-comments"></i> Chat</a>
            <a href="../logout"><i class="fa fa-sign-out-alt"></i> Logout</a>
        </div>

        <!-- Chat -->
        <div class="col-md-10 p-4 text-white">

            <h3><i class="fa fa-comments"></i> Chat with Admin</h3>

            <div class="chat-container mt-3">

                <!-- Messages -->
                <div class="messages">
                    <%
                        for (Message m : messages) {
                            if (m.getSenderId() == user.getId()) {
                    %>
                        <div class="msg-user">
                            <div class="bubble user-bubble">
                                <%= m.getMessage() %>
                            </div>
                        </div>
                    <%
                            } else {
                    %>
                        <div class="msg-admin">
                            <div class="bubble admin-bubble">
                                <%= m.getMessage() %>
                            </div>
                        </div>
                    <%
                            }
                        }
                    %>
                </div>

                <!-- Input -->
                <form action="<%= request.getContextPath() %>/sendMessage" method="post" class="input-box">
                    <input type="hidden" name="receiverId" value="1">

                    <div class="input-group">
                        <input type="text" name="message" class="form-control"
                               placeholder="Type message..." required>

                        <button class="btn btn-info">
                            <i class="fa fa-paper-plane"></i>
                        </button>
                    </div>
                </form>

            </div>

        </div>

    </div>
</div>

</body>
</html>