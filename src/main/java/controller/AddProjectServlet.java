package controller;

import util.DBConnection;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet("/AddProjectServlet")

public class AddProjectServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String projectName =
                request.getParameter("projectName");

        String projectDescription =
                request.getParameter("projectDescription");

        String projectStatus =
                request.getParameter("projectStatus");

        try{

            Connection con =
                    DBConnection.getConnection();

            String query =
                    "INSERT INTO projects(project_name,project_description,project_status) VALUES(?,?,?)";

            PreparedStatement ps =
                    con.prepareStatement(query);

            ps.setString(1,projectName);

            ps.setString(2,projectDescription);

            ps.setString(3,projectStatus);

            ps.executeUpdate();

            response.sendRedirect("views/viewProjects.jsp");


        }

        catch(Exception e){

            e.printStackTrace();

        }

    }

}