<!DOCTYPE html>
<html>

<head>

    <title>DevOps Portal Login</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <link rel="preconnect" href="https://fonts.googleapis.com">

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">

    <link rel="stylesheet" href="../css/style.css">

</head>

<body>

<div class="container d-flex justify-content-center align-items-center"
     style="min-height:100vh;">

    <div class="login-card p-4"
         style="
         width:450px;
         ">

        <!-- LOGO -->

        <div class="text-center mb-4">

            <h1 class="logo"
                style="
                font-size:42px;
                ">

                DevOps Portal

            </h1>

            <p style="
               color:#e2e8f0;
               font-size:16px;
               margin-top:12px;
               ">

                Secure Admin Login Panel

            </p>

        </div>

        <!-- TITLE -->

        <h2 class="text-center mb-4"
            style="
            font-weight:700;
            font-size:38px;
            color:white;
            ">

            Welcome Back

        </h2>

        <!-- FORM -->

        <form action="../LoginServlet"
              method="post">

            <!-- EMAIL -->

            <div class="mb-4">

                <label style="
                       font-size:16px;
                       margin-bottom:10px;
                       color:#f1f5f9;
                       ">

                    Email

                </label>

                <input type="email"
                       name="email"
                       class="form-control"
                       placeholder="Enter your email"
                       style="
                       height:55px;
                       border-radius:14px;
                       background:rgba(255,255,255,0.08);
                       border:1px solid rgba(255,255,255,0.08);
                       color:white;
                       font-size:16px;
                       box-shadow:none;
                       ">

            </div>

            <!-- PASSWORD -->

            <div class="mb-4">

                <label style="
                       font-size:16px;
                       margin-bottom:10px;
                       color:#f1f5f9;
                       ">

                    Password

                </label>

                <input type="password"
                       name="password"
                       class="form-control"
                       placeholder="Enter your password"
                       style="
                       height:55px;
                       border-radius:14px;
                       background:rgba(255,255,255,0.08);
                       border:1px solid rgba(255,255,255,0.08);
                       color:white;
                       font-size:16px;
                       box-shadow:none;
                       ">

            </div>

            <!-- BUTTON -->

            <button class="login-btn w-100"
                    style="
                    font-size:18px;
                    padding:12px;
                    ">

                Login To Dashboard

            </button>

        </form>

    </div>

</div>

</body>

</html>