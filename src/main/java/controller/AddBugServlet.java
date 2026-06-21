package controller;

import util.DBConnection;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;

@WebServlet("/AddBugServlet")

public class AddBugServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String bugTitle =
                request.getParameter("bugTitle");

        String bugDescription =
                request.getParameter("bugDescription");

        String priority =
                request.getParameter("priority");

        String status =
                request.getParameter("status");

        try{

            Connection con =
                    DBConnection.getConnection();

            String query =
                    "INSERT INTO bugs(bug_title,bug_description,priority,status) VALUES(?,?,?,?)";

            PreparedStatement ps =
                    con.prepareStatement(query);

            ps.setString(1,bugTitle);

            ps.setString(2,bugDescription);

            ps.setString(3,priority);

            ps.setString(4,status);

            ps.executeUpdate();

            response.getWriter().println(
                    "Bug Added Successfully"
            );

        }

        catch(Exception e){

            e.printStackTrace();

        }

    }

}