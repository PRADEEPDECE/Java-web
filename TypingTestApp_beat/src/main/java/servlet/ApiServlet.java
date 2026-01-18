package servlet;

import com.google.gson.Gson;
import com.google.gson.GsonBuilder;
import dao.ResultDAO;
import model.TypingResult;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.IOException;

public class ApiServlet extends HttpServlet {
    protected void doGet(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {

        String uid = req.getParameter("userId");
        if (uid == null) {
            resp.setStatus(400);
            resp.getWriter().write("userId required");
            return;
        }

        int userId = Integer.parseInt(uid);
        // Fetch typing results from DAO
        java.util.List<TypingResult> results = ResultDAO.getResultsByUser(userId);

        resp.setContentType("application/json");
        resp.setCharacterEncoding("UTF-8");

        // Use Gson with ISO 8601 date format
        Gson gson = new GsonBuilder().setDateFormat("yyyy-MM-dd'T'HH:mm:ss").create();
        gson.toJson(results, resp.getWriter());
    }
}
