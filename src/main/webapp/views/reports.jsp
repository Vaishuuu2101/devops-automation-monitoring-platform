<%@ page import="java.sql.*" %>
<%@ page import="util.DBConnection" %>

<!DOCTYPE html>
<html>

<head>

    <title>Reports Dashboard</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <link rel="stylesheet"
          href="../css/style.css">

</head>

<body>

<div class="container py-5">

    <div class="hero-section text-center">

        <div class="success-text">
            DevOps Analytics
        </div>

        <div class="hero-title"
             style="font-size:60px;">

            Reports Dashboard

        </div>

    </div>

    <div class="row g-4 mt-4">

        <%

            int totalProjects = 0;
            int completedProjects = 0;
            int pendingProjects = 0;
            int totalBugs = 0;

            int totalPipelines = 0;
            int successPipelines = 0;
            int failedPipelines = 0;

            String topLanguage = "N/A";

            try{

                Connection con =
                        DBConnection.getConnection();

                /* PROJECT REPORTS */

                PreparedStatement ps1 =
                        con.prepareStatement(
                                "SELECT COUNT(*) FROM projects"
                        );

                ResultSet rs1 =
                        ps1.executeQuery();

                if(rs1.next()){

                    totalProjects = rs1.getInt(1);

                }

                PreparedStatement ps2 =
                        con.prepareStatement(
                                "SELECT COUNT(*) FROM projects WHERE project_status='Completed'"
                        );

                ResultSet rs2 =
                        ps2.executeQuery();

                if(rs2.next()){

                    completedProjects = rs2.getInt(1);

                }

                PreparedStatement ps3 =
                        con.prepareStatement(
                                "SELECT COUNT(*) FROM projects WHERE project_status='Pending'"
                        );

                ResultSet rs3 =
                        ps3.executeQuery();

                if(rs3.next()){

                    pendingProjects = rs3.getInt(1);

                }

                PreparedStatement ps4 =
                        con.prepareStatement(
                                "SELECT COUNT(*) FROM bugs"
                        );

                ResultSet rs4 =
                        ps4.executeQuery();

                if(rs4.next()){

                    totalBugs = rs4.getInt(1);

                }

                /* PIPELINE REPORTS */

                PreparedStatement ps5 =
                        con.prepareStatement(
                                "SELECT COUNT(*) FROM pipeline_logs"
                        );

                ResultSet rs5 =
                        ps5.executeQuery();

                if(rs5.next()){

                    totalPipelines = rs5.getInt(1);

                }

                PreparedStatement ps6 =
                        con.prepareStatement(
                                "SELECT COUNT(*) FROM pipeline_logs WHERE status='SUCCESS'"
                        );

                ResultSet rs6 =
                        ps6.executeQuery();

                if(rs6.next()){

                    successPipelines = rs6.getInt(1);

                }

                PreparedStatement ps7 =
                        con.prepareStatement(
                                "SELECT COUNT(*) FROM pipeline_logs WHERE status='FAILED'"
                        );

                ResultSet rs7 =
                        ps7.executeQuery();

                if(rs7.next()){

                    failedPipelines = rs7.getInt(1);

                }

                PreparedStatement ps8 =
                        con.prepareStatement(
                                "SELECT language,COUNT(*) AS total FROM pipeline_logs GROUP BY language ORDER BY total DESC LIMIT 1"
                        );

                ResultSet rs8 =
                        ps8.executeQuery();

                if(rs8.next()){

                    topLanguage =
                            rs8.getString("language");

                }

            }

            catch(Exception e){

                e.printStackTrace();

            }

        %>

        <!-- TOTAL PROJECTS -->

        <div class="col-lg-3">

            <div class="dashboard-card text-center">

                <h2>
                    <%= totalProjects %>
                </h2>

                <p>
                    Total Projects
                </p>

            </div>

        </div>

        <!-- COMPLETED -->

        <div class="col-lg-3">

            <div class="dashboard-card text-center">

                <h2>
                    <%= completedProjects %>
                </h2>

                <p>
                    Completed Projects
                </p>

            </div>

        </div>

        <!-- PENDING -->

        <div class="col-lg-3">

            <div class="dashboard-card text-center">

                <h2>
                    <%= pendingProjects %>
                </h2>

                <p>
                    Pending Projects
                </p>

            </div>

        </div>

        <!-- BUGS -->

        <div class="col-lg-3">

            <div class="dashboard-card text-center">

                <h2>
                    <%= totalBugs %>
                </h2>

                <p>
                    Total Bugs
                </p>

            </div>

        </div>

        <!-- TOTAL PIPELINES -->

        <div class="col-lg-3">

            <div class="dashboard-card text-center">

                <h2>
                    <%= totalPipelines %>
                </h2>

                <p>
                    Total Pipelines
                </p>

            </div>

        </div>

        <!-- SUCCESS -->

        <div class="col-lg-3">

            <div class="dashboard-card text-center">

                <h2>
                    <%= successPipelines %>
                </h2>

                <p>
                    Successful Deployments
                </p>

            </div>

        </div>

        <!-- FAILED -->

        <div class="col-lg-3">

            <div class="dashboard-card text-center">

                <h2>
                    <%= failedPipelines %>
                </h2>

                <p>
                    Failed Pipelines
                </p>

            </div>

        </div>

        <!-- TOP LANGUAGE -->

        <div class="col-lg-3">

            <div class="dashboard-card text-center">

                <h2>
                    <%= topLanguage %>
                </h2>

                <p>
                    Most Used Language
                </p>

            </div>

        </div>

        <!-- SUCCESS RATE -->

        <div class="col-lg-6">

            <div class="login-card p-4 text-center">

                <h2 class="mb-4">
                    Deployment Success Rate
                </h2>

                <div class="progress"
                     style="height:40px;
                     border-radius:20px;">

                    <div class="progress-bar
                                progress-bar-striped
                                progress-bar-animated"

                         style="width:<%= successPipelines * 100 / (totalPipelines == 0 ? 1 : totalPipelines) %>%;
                         font-size:18px;
                         background:#16a34a;">

                        <%= successPipelines * 100 / (totalPipelines == 0 ? 1 : totalPipelines) %>%

                    </div>

                </div>

            </div>

        </div>

        <!-- FAILURE RATE -->

        <div class="col-lg-6">

            <div class="login-card p-4 text-center">

                <h2 class="mb-4">
                    Failure Rate
                </h2>

                <div class="progress"
                     style="height:40px;
                     border-radius:20px;">

                    <div class="progress-bar
                                progress-bar-striped
                                progress-bar-animated"

                         style="width:<%= failedPipelines * 100 / (totalPipelines == 0 ? 1 : totalPipelines) %>%;
                         font-size:18px;
                         background:#dc2626;">

                        <%= failedPipelines * 100 / (totalPipelines == 0 ? 1 : totalPipelines) %>%

                    </div>

                </div>

            </div>

        </div>

    </div>

    <br><br>

    <a href="dashboard.jsp">

        <button class="login-btn">

            Back To Dashboard

        </button>

    </a>

</div>

</body>

</html>