package controller;

import util.DBConnection;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet("/UpdateProjectServlet")

public class UpdateProjectServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        int id =
                Integer.parseInt(
                        request.getParameter("id")
                );

        String status =
                request.getParameter("status");

        try{

            Connection con =
                    DBConnection.getConnection();

            String query =
                    "UPDATE projects SET project_status=? WHERE id=?";

            PreparedStatement ps =
                    con.prepareStatement(query);

            ps.setString(1,status);

            ps.setInt(2,id);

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