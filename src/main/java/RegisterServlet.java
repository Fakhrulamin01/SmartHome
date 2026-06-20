/*
 * Click nbfs://nbhost/SystemFileSystem/Templates/Licenses/license-default.txt to change this license
 * Click nbfs://nbhost/SystemFileSystem/Templates/JSP_Servlet/Servlet.java to edit this template
 */

import java.io.IOException;
import jakarta.servlet.annotation.WebServlet;
import jakarta.servlet.ServletException;
import jakarta.servlet.http.HttpServlet;
import jakarta.servlet.http.HttpServletRequest;
import jakarta.servlet.http.HttpServletResponse;

/**
 *
 * @author Fakhrul Amin
 */
@WebServlet("/registerServlet")
public class RegisterServlet extends HttpServlet {
    private UserDAO userDAO;

    public void init() {
        userDAO = new UserDAO(
            getServletContext().getInitParameter("jdbcURL"),
            getServletContext().getInitParameter("jdbcUsername"),
            getServletContext().getInitParameter("jdbcPassword")
        );
    }

    protected void doPost(HttpServletRequest request, HttpServletResponse response)
            throws ServletException, IOException {
        String username = request.getParameter("username");
        String password = request.getParameter("password");
        String email = request.getParameter("email");

        User user = new User();
        user.setUsername(username);
        user.setPassword(password);
        user.setEmail(email);

        try {
            boolean success = userDAO.registerUser(user);
            if (success) {
                request.setAttribute("successMessage", "Registration successful!");
            } else {
                request.setAttribute("errorMessage", "Registration failed, account already created.");
            }
            request.getRequestDispatcher("createAccount.jsp").forward(request, response);
        } catch (Exception e) {
            throw new ServletException("Database access error", e);
        }
    }
}
