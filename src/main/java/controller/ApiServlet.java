package controller;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import java.io.IOException;

@WebServlet("/ApiServlet")

public class ApiServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        response.setContentType("application/json");

        String jsonResponse =

                "{"
                        + "\"project\":\"DevOps Automation Platform\","
                        + "\"pipeline_status\":\"SUCCESS\","
                        + "\"build\":\"PASSED\","
                        + "\"testing\":\"PASSED\","
                        + "\"deployment\":\"COMPLETED\""
                        + "}";

        response.getWriter().write(jsonResponse);

    }

}