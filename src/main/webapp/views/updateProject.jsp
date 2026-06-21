<%@ page import="java.sql.*" %>
<%@ page import="util.DBConnection" %>

<!DOCTYPE html>
<html>

<head>

    <title>Update Project</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

</head>

<body style="background:#0f172a; color:white;">

<div class="container mt-5">

    <div class="card bg-dark text-white p-5">

        <h1 class="mb-4">
            Update Project Status
        </h1>

        <%

            int id =
                    Integer.parseInt(
                            request.getParameter("id")
                    );

            Connection con =
                    DBConnection.getConnection();

            String query =
                    "SELECT * FROM projects WHERE id=?";

            PreparedStatement ps =
                    con.prepareStatement(query);

            ps.setInt(1,id);

            ResultSet rs =
                    ps.executeQuery();

            if(rs.next()){

        %>

        <form action="../UpdateProjectServlet" method="post">

            <input type="hidden"
                   name="id"
                   value="<%= rs.getInt("id") %>">

            <div class="mb-3">

                <label>Project Name</label>

                <input type="text"
                       class="form-control"
                       value="<%= rs.getString("project_name") %>"
                       readonly>

            </div>

            <div class="mb-3">

                <label>Status</label>

                <select name="status"
                        class="form-control">

                    <option>Pending</option>

                    <option>In Progress</option>

                    <option>Completed</option>

                </select>

            </div>

            <button class="btn btn-warning">
                Update Status
            </button>

        </form>

        <%

            }

        %>

    </div>

</div>

</body>

</html>