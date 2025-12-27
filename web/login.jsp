<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@page import="java.io.*,java.sql.*,java.util.*"%>

<%
    // Fixed admin credentials
    String fixedAdminUsername = "admin";
    String fixedAdminPassword = "admin123";

    // Get the entered username and password from the form
    String enteredUsername = request.getParameter("username");
    String enteredPassword = request.getParameter("password");

    // Check if the entered credentials match the fixed admin credentials
    if (enteredUsername != null && enteredPassword != null &&
            enteredUsername.equals(fixedAdminUsername) && enteredPassword.equals(fixedAdminPassword)) {
        // Successful login, redirect to the admin page
        response.sendRedirect("admindashboard.html");
    } else {
        // Invalid credentials, display an error message
        response.setContentType("text/html");
        response.setCharacterEncoding("UTF-8");
        response.getWriter().println("<!DOCTYPE html>");
        response.getWriter().println("<html lang=\"en\">");
        response.getWriter().println("<head>");
        response.getWriter().println("<meta charset=\"UTF-8\">");
        response.getWriter().println("<meta name=\"viewport\" content=\"width=device-width, initial-scale=1.0\">");
        response.getWriter().println("<title>Login Error</title>");
        response.getWriter().println("<style>");
        response.getWriter().println("body {");
        response.getWriter().println("    display: flex;");
        response.getWriter().println("    justify-content: center;");
        response.getWriter().println("    align-items: center;");
        response.getWriter().println("    min-height: 100vh;");
        response.getWriter().println("    background: url(Hotel1.jpg) no-repeat;");
        response.getWriter().println("    background-size: cover;");
        response.getWriter().println("    background-position: center;");
        response.getWriter().println("    margin: 0;");
        response.getWriter().println("}");
        response.getWriter().println(".wrapper {");
        response.getWriter().println("    text-align: center;");
        response.getWriter().println("    padding: 20px;");
        response.getWriter().println("    background: rgba(255, 255, 255, 0.8);");
        response.getWriter().println("    border: 2px solid black;");
        response.getWriter().println("    border-radius: 12px;");
        response.getWriter().println("    color: purple;");
        response.getWriter().println("}");
        response.getWriter().println("h1 {");
        response.getWriter().println("    font-size: 30px;");
        response.getWriter().println("    color: red;");
        response.getWriter().println("}");
        response.getWriter().println("p {");
        response.getWriter().println("    font-size: 18px;");
        response.getWriter().println("    margin-top: 20px;");
        response.getWriter().println("}");
        response.getWriter().println("</style>");
        response.getWriter().println("</head>");
        response.getWriter().println("<body>");
        response.getWriter().println("<div class=\"wrapper\">");
        response.getWriter().println("<h1>Login Error</h1>");
        response.getWriter().println("<p>Incorrect username or password. Please try again.</p>");
        response.getWriter().println("<a href=\"login.html\">Go back to login</a>");
        response.getWriter().println("</div>");
        response.getWriter().println("</body>");
        response.getWriter().println("</html>");
    }
%>
