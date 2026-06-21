package controller;

import util.DBConnection;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import java.io.IOException;
import java.sql.Connection;
import java.sql.PreparedStatement;
import java.sql.ResultSet;

@WebServlet("/LoginServlet")

public class LoginServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        String email =
                request.getParameter("email");

        String password =
                request.getParameter("password");

        try{

            Connection con =
                    DBConnection.getConnection();

            String query =
                    "SELECT * FROM users WHERE email=? AND password=?";

            PreparedStatement ps =
                    con.prepareStatement(query);

            ps.setString(1,email);

            ps.setString(2,password);

            ResultSet rs =
                    ps.executeQuery();

            if(rs.next()){

                String role =
                        rs.getString("role");

                HttpSession session =
                        request.getSession();

                session.setAttribute("role",role);

                if(role.equals("Admin")){

                    response.sendRedirect("views/dashboard.jsp");

                }

                else if(role.equals("Developer")){

                    response.sendRedirect("views/pipeline.jsp");

                }

                else if(role.equals("Tester")){

                    response.sendRedirect("views/reports.jsp");

                }

            }

            else{

                response.getWriter().println(
                        "Invalid Email or Password"
                );

            }

        }

        catch(Exception e){

            e.printStackTrace();

        }

    }

}