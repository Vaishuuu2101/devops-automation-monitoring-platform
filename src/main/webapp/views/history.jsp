<%@ page import="java.sql.*" %>
<%@ page import="util.DBConnection" %>

<!DOCTYPE html>
<html>

<head>

    <title>Pipeline History</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <link rel="stylesheet"
          href="../css/style.css">

</head>

<body>

<div class="container py-5">

    <div class="hero-section">

        <div class="success-text">
            Deployment History
        </div>

        <div class="hero-title"
             style="font-size:55px;">

            Pipeline Logs

        </div>

    </div>

    <div class="login-card p-4 mt-5">

        <table class="table table-dark table-bordered table-hover">

            <thead>

            <tr>

                <th>ID</th>

                <th>Language</th>

                <th>Status</th>

                <th>Environment</th>

                <th>Date</th>

            </tr>

            </thead>

            <tbody>

            <%

                try{

                    Connection con =
                            DBConnection.getConnection();

                    String query =
                            "SELECT * FROM pipeline_logs ORDER BY id DESC";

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
                    <%= rs.getString("language") %>
                </td>

                <td>
                    <%= rs.getString("status") %>
                </td>

                <td>
                    <%= rs.getString("environment") %>
                </td>

                <td>
                    <%= rs.getTimestamp("run_date") %>
                </td>

            </tr>

            <%

                    }

                }

                catch(Exception e){

                    out.println(e);

                }

            %>

            </tbody>

        </table>

        <br>

        <a href="dashboard.jsp">

            <button class="login-btn">

                Back To Dashboard

            </button>

        </a>

    </div>

</div>

</body>

</html>