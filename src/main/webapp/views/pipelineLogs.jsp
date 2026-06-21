<%@ page import="java.sql.*" %>
<%@ page import="util.DBConnection" %>

<!DOCTYPE html>
<html>

<head>

    <title>Pipeline Logs</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <link rel="stylesheet" href="../css/style.css">

    <link rel="preconnect" href="https://fonts.googleapis.com">

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">

</head>

<body>

<div class="container py-5">

    <!-- TOP BAR -->

    <div class="d-flex justify-content-between align-items-center mb-4">

        <div class="logo">
            DevOps Portal
        </div>

        <a href="dashboard.jsp">

            <button class="logout-btn">
                Back
            </button>

        </a>

    </div>

    <!-- HERO -->

    <div class="hero-section">

        <div class="success-text">
            DevOps Analytics
        </div>

        <div class="hero-title"
             style="font-size:60px;">

            Pipeline Logs

        </div>

        <div class="hero-subtitle">

            Monitor all CI/CD pipeline executions,
            deployment status and activity history.

        </div>

    </div>

    <!-- TABLE -->

    <div class="login-card p-5 mt-5">

        <table class="table table-dark table-hover table-bordered text-center align-middle">

            <thead>

            <tr>

                <th>ID</th>

                <th>Language</th>

                <th>Status</th>

                <th>Run Date</th>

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

                    <%

                        String status =
                                rs.getString("status");

                        if(status.equals("SUCCESS")){

                    %>

                    <span class="badge bg-success p-2">

                        SUCCESS

                    </span>

                    <%

                    }

                    else{

                    %>

                    <span class="badge bg-danger p-2">

                        FAILED

                    </span>

                    <%

                        }

                    %>

                </td>

                <td>
                    <%= rs.getTimestamp("run_date") %>
                </td>

            </tr>

            <%

                    }

                }

                catch(Exception e){

                    e.printStackTrace();

                }

            %>

            </tbody>

        </table>

    </div>

</div>

</body>

</html>