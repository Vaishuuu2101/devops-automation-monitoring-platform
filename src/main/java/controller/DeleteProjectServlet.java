package controller;

import util.DBConnection;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet("/DeleteProjectServlet")

public class DeleteProjectServlet extends HttpServlet {

    protected void doGet(HttpServletRequest request,
                         HttpServletResponse response)
            throws ServletException, IOException {

        int id =
                Integer.parseInt(
                        request.getParameter("id")
                );

        try{

            Connection con =
                    DBConnection.getConnection();

            String query =
                    "DELETE FROM projects WHERE id=?";

            PreparedStatement ps =
                    con.prepareStatement(query);

            ps.setInt(1,id);

            ps.executeUpdate();

            response.sendRedirect(
                    "views/viewProjects.jsp"
            );

        }

        catch(Exception e){

            e.printStackTrace();

        }

    }

}