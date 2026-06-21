<!DOCTYPE html>
<html>

<head>

    <title>DevOps Project Management Portal</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <link rel="preconnect" href="https://fonts.googleapis.com">

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">

    <link rel="stylesheet" href="css/style.css">

</head>

<body>

<!-- NAVBAR -->

<nav class="navbar navbar-expand-lg px-4 py-4">

    <div class="container">

        <a class="logo text-decoration-none"
           href="#">

            DevOps Portal

        </a>

        <div>

            <a class="text-white text-decoration-none me-4"
               style="font-size:17px;"
               href="#">

                Home

            </a>

            <a class="text-white text-decoration-none me-4"
               style="font-size:17px;"
               href="#features">

                Features

            </a>

            <a class="text-white text-decoration-none"
               style="font-size:17px;"
               href="#about">

                About

            </a>

        </div>

    </div>

</nav>

<!-- HERO SECTION -->

<div class="container dashboard-wrapper">

    <div class="hero-section mt-4">

        <div class="success-text"
             style="
             font-size:24px;
             ">

            Modern DevOps Management Platform

        </div>

        <div class="hero-title"
             style="
             font-size:68px;
             ">

            DevOps Project <br>
            Management Portal

        </div>

        <div class="hero-subtitle"
             style="
             max-width:950px;
             margin:auto;
             ">

            Manage projects, monitor CI/CD pipelines,
            track bugs and generate deployment analytics
            from one professional dashboard.

        </div>

        <a href="views/login.jsp"
           class="btn login-btn mt-5 px-5 py-3"
           style="
           font-size:18px;
           ">

            Get Started

        </a>

    </div>

</div>

<!-- FEATURES -->

<div class="container dashboard-wrapper modules-section"
     id="features">

    <div class="text-center mb-5">

        <h1 style="
            font-size:52px;
            font-weight:700;
            color:white;
            ">

            Platform Features

        </h1>

    </div>

    <div class="row g-4 modules-row">

        <!-- CARD 1 -->

        <div class="col-lg-3 col-md-6">

            <div class="dashboard-card">

                <h2>User Management</h2>

                <p>

                    Manage developers, testers and assign project roles efficiently.

                </p>

            </div>

        </div>

        <!-- CARD 2 -->

        <div class="col-lg-3 col-md-6">

            <div class="dashboard-card">

                <h2>Project Tracking</h2>

                <p>

                    Track project progress, status updates and deployment flow.

                </p>

            </div>

        </div>

        <!-- CARD 3 -->

        <div class="col-lg-3 col-md-6">

            <div class="dashboard-card">

                <h2>Bug Tracking</h2>

                <p>

                    Raise bugs, resolve issues and monitor bug lifecycle.

                </p>

            </div>

        </div>

        <!-- CARD 4 -->

        <div class="col-lg-3 col-md-6">

            <div class="dashboard-card">

                <h2>CI/CD Pipeline</h2>

                <p>

                    Simulate build automation, testing and deployment activities.

                </p>

            </div>

        </div>

    </div>

</div>

<!-- ABOUT SECTION -->

<div class="container dashboard-wrapper mt-5 mb-5"
     id="about">

    <div class="hero-section text-center">

        <h1 class="hero-title"
            style="
            font-size:55px;
            ">

            About Platform

        </h1>

        <p class="hero-subtitle mt-4">

            This platform is inspired by modern DevOps tools like Jira,
            Jenkins and GitHub Actions. It combines project management,
            deployment monitoring, reporting and bug tracking in one system.

        </p>

    </div>

</div>

</body>

</html>