package servlet;

import com.google.gson.Gson;
import dao.ResultDAO;
import model.TypingResult;

import javax.servlet.*;
import javax.servlet.http.*;
import java.io.BufferedReader;
import java.io.IOException;

public class TypingResultServlet extends HttpServlet {
    protected void doPost(HttpServletRequest req, HttpServletResponse resp)
            throws ServletException, IOException {
        StringBuilder sb = new StringBuilder();
        try (BufferedReader reader = req.getReader()) {
            String line;
            while ((line = reader.readLine()) != null) sb.append(line);
        }
        TypingResult r = new Gson().fromJson(sb.toString(), TypingResult.class);
        if (r != null && ResultDAO.saveResult(r)) {
            resp.setStatus(201);
            resp.getWriter().write("{'status':'ok'}");
        } else {
            resp.setStatus(500);
            resp.getWriter().write("{'status':'error'}");
        }
    }
}
