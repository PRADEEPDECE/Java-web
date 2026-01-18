package servlet;

import dao.UserDAO;
import model.User;
import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class RegisterServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        String username = req.getParameter("username");
        String email = req.getParameter("email");
        String password = req.getParameter("password");

        User u = new User();
        u.setUsername(username); u.setEmail(email); u.setPassword(password);

        if (UserDAO.create(u)) {
            resp.sendRedirect("login.jsp");
        } else {
            req.setAttribute("error", "Unable to register user (username may exist).");
            req.getRequestDispatcher("register.jsp").forward(req, resp);
        }
    }
}
