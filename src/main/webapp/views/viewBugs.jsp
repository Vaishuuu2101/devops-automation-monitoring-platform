<%@ page import="java.sql.*" %>
<%@ page import="util.DBConnection" %>

<!DOCTYPE html>
<html>

<head>

    <title>View Bugs</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

</head>

<body style="background:#0f172a; color:white;">

<div class="container mt-5">

    <div class="card bg-dark text-white p-5">

        <h1 class="mb-4">
              View Bugs
        </h1>

        <table class="table table-dark table-bordered">

            <tr>

                <th>ID</th>

                <th>Bug Title</th>

                <th>Description</th>

                <th>Priority</th>

                <th>Status</th>

            </tr>

            <%

                try{

                    Connection con =
                            DBConnection.getConnection();

                    String query =
                            "SELECT * FROM bugs";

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
                    <%= rs.getString("bug_title") %>
                </td>

                <td>
                    <%= rs.getString("bug_description") %>
                </td>

                <td>
                    <%= rs.getString("priority") %>
                </td>

                <td>
                    <%= rs.getString("status") %>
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