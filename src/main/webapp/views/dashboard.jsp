<!DOCTYPE html>
<html>

<head>

    <title>DevOps Dashboard</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <link rel="preconnect" href="https://fonts.googleapis.com">

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">

    <link rel="stylesheet" href="../css/style.css">

</head>

<body>

<div class="container py-4 dashboard-wrapper">

    <!-- TOP BAR -->

    <div class="d-flex justify-content-between align-items-center mb-4">

        <div class="logo">
            DevOps Portal
        </div>

        <a href="../LogoutServlet">

            <button class="logout-btn">
                Logout
            </button>

        </a>

    </div>

    <!-- HERO SECTION -->

    <div class="hero-section">

        <div class="success-text">
            Login Successful
        </div>

        <div class="hero-title">
            Welcome To <br>
            DevOps Dashboard
        </div>

        <div class="hero-subtitle">

            Manage projects, track bugs, monitor CI/CD pipelines,
            deployment activities and analytics from one premium dashboard.

        </div>

    </div>

    <!-- MODULES -->

    <div class="row modules-row g-4">

        <!-- ADD PROJECT -->

        <div class="col-lg-3 col-md-6">

            <a href="addProject.jsp"
               style="text-decoration:none;">

                <div class="dashboard-card">

                    <h2>Add Project</h2>

                    <p>
                        Create, manage and monitor DevOps projects efficiently.
                    </p>

                </div>

            </a>

        </div>

        <!-- BUG TRACKING -->

        <div class="col-lg-3 col-md-6">

            <a href="addBug.jsp"
               style="text-decoration:none;">

                <div class="dashboard-card">

                    <h2>Bug Tracking</h2>

                    <p>
                        Track bugs, issues and project errors professionally.
                    </p>

                </div>

            </a>

        </div>

        <!-- CI/CD -->

        <div class="col-lg-3 col-md-6">

            <a href="pipeline.jsp"
               style="text-decoration:none;">

                <div class="dashboard-card">

                    <h2>CI/CD</h2>

                    <p>
                        Monitor build pipeline and deployment automation.
                    </p>

                </div>

            </a>

        </div>

        <!-- REPORTS -->

        <div class="col-lg-3 col-md-6">

            <a href="reports.jsp"
               style="text-decoration:none;">

                <div class="dashboard-card">

                    <h2>Reports</h2>

                    <p>
                        View analytics, admin reports and performance charts.
                    </p>

                </div>

            </a>

        </div>

        <!-- HISTORY -->

        <div class="col-lg-3 col-md-6">

            <a href="history.jsp"
               style="text-decoration:none;">

                <div class="dashboard-card">

                    <h2>History</h2>

                    <p>

                        View previous deployments,
                        pipeline executions and logs.

                    </p>

                </div>

            </a>

        </div>

        <!-- SERVER STATUS -->

        <div class="col-lg-3 col-md-6">

            <div class="dashboard-card">

                <h2>Server</h2>

                <p>

                    Status : Online
                    <br><br>

                    CPU Usage : 72%
                    <br><br>

                    Active Users : 18

                </p>

            </div>

        </div>

    </div>

</div>

</body>

</html>