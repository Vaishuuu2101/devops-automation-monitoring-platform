<%@ page import="java.sql.*" %>
<%@ page import="util.DBConnection" %>

<!DOCTYPE html>
<html>

<head>

    <title>View Projects</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

</head>

<body style="background:#0f172a; color:white;">

<div class="container mt-5">

    <div class="card bg-dark text-white p-5">

        <h1 class="mb-4">
            View Projects
        </h1>

        <table class="table table-dark table-bordered">

            <tr>

                <th>ID</th>

                <th>Project Name</th>

                <th>Description</th>

                <th>Status</th>

                <th>Actions</th>

            </tr>

            <%

                try{

                    Connection con =
                            DBConnection.getConnection();

                    String query =
                            "SELECT * FROM projects";

                    PreparedStatement ps =
                            con.prepareStatement(query);

                    ResultSet rs =
                            ps.executeQuery();

                    while(rs.next()){

            %>

            <tr>

                <td>
                    <%= rs.getInt("id") %>
                </td>

                <td>
                    <%= rs.getString("project_name") %>
                </td>

                <td>
                    <%= rs.getString("project_description") %>
                </td>

                <td>
                    <%= rs.getString("project_status") %>
                </td>

                <td>

                    <a href="updateProject.jsp?id=<%= rs.getInt("id") %>">

                        <button class="btn btn-warning btn-sm">
                            Update
                        </button>

                    </a>

                    <a href="../DeleteProjectServlet?id=<%= rs.getInt("id") %>">

                        <button class="btn btn-danger btn-sm">
                            Delete
                        </button>

                    </a>

                </td>

            </tr>

            <%

                    }

                }

                catch(Exception e){

                    e.printStackTrace();

                }

            %>

        </table>

    </div>

</div>

</body>

</html>