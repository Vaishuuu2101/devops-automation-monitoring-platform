<!DOCTYPE html>
<html>

<head>

    <title>CI/CD Pipeline</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

    <link rel="preconnect" href="https://fonts.googleapis.com">

    <link href="https://fonts.googleapis.com/css2?family=Poppins:wght@300;400;500;600;700;800&display=swap" rel="stylesheet">

    <link rel="stylesheet" href="../css/style.css">

</head>

<body>

<div class="main-container">

    <div class="top-bar">

        <div class="logo">
            DevOps Portal
        </div>

        <a href="dashboard.jsp">

            <button class="logout-btn">
                Back
            </button>

        </a>

    </div>

    <div class="hero-section">

        <div class="success-text">
            CI/CD Pipeline Simulator
        </div>

        <div class="hero-title"
             style="font-size:60px;">

            Build | Test | Deploy

        </div>

        <div class="hero-subtitle">

            Simulate real DevOps pipeline execution
            with multiple programming languages.

        </div>

    </div>

    <div class="container mt-5">

        <div class="login-card p-5">

            <form id="pipelineForm"
                  action="../PipelineServlet"
                  method="post">

                <!-- LANGUAGE -->

                <div class="mb-4">

                    <label class="mb-2"
                           style="font-size:20px;">

                        Select Language

                    </label>

                    <select name="language"
                            class="form-select"

                            style="
                            height:60px;
                            border-radius:15px;
                            background:rgba(255,255,255,0.08);
                            color:white;
                            border:none;
                            font-size:18px;
                            ">

                        <option value="Java">
                            Java
                        </option>

                        <option value="Python">
                            Python
                        </option>

                        <option value="C++">
                            C++
                        </option>

                    </select>

                </div>

                <!-- ENVIRONMENT -->

                <div class="mb-4">

                    <label class="mb-2"
                           style="font-size:20px;">

                        Select Environment

                    </label>

                    <select name="environment"
                            class="form-select"

                            style="
                            height:60px;
                            border-radius:15px;
                            background:rgba(255,255,255,0.08);
                            color:white;
                            border:none;
                            font-size:18px;
                            ">

                        <option value="Development">
                            Development
                        </option>

                        <option value="QA">
                            QA Testing
                        </option>

                        <option value="Production">
                            Production
                        </option>

                    </select>

                </div>

                <!-- BRANCH -->

                <div class="mb-4">

                    <label class="mb-2"
                           style="font-size:20px;">

                        Select Branch

                    </label>

                    <select class="form-select"

                            style="
                            height:60px;
                            border-radius:15px;
                            background:rgba(255,255,255,0.08);
                            color:white;
                            border:none;
                            font-size:18px;
                            ">

                        <option>main</option>
                        <option>dev</option>
                        <option>feature-login</option>

                    </select>

                </div>

                <!-- CODE -->

                <div class="mb-4">

                    <label class="mb-2"
                           style="font-size:20px;">

                        Enter Code

                    </label>

                    <textarea
                            id="codeBox"
                            name="code"
                            rows="10"
                            class="form-control"

                            placeholder="Write your code here..."

                            style="
                            border-radius:20px;
                            background:rgba(255,255,255,0.08);
                            color:white;
                            border:none;
                            padding:20px;
                            font-size:16px;
                            resize:none;
                            ">

                    </textarea>

                </div>

                <!-- LOADING ANIMATION -->

                <div id="loadingBox"
                     style="
                     display:none;
                     color:lime;
                     margin-top:20px;
                     text-align:center;
                     ">

                    <h3>Building Project...</h3>

                    <h3>Running Test Cases...</h3>

                    <h3>Deploying Application...</h3>

                </div>

                <!-- SUCCESS MESSAGE -->

                <div id="toastMessage"
                     style="
                     display:none;
                     background:#28a745;
                     color:white;
                     padding:15px;
                     margin-top:20px;
                     border-radius:10px;
                     text-align:center;
                     font-size:18px;
                     font-weight:600;
                     ">

                      Pipeline Executed Successfully

                     <br><br>

                      Alert Sent To DevOps Team

                </div>

                <!-- BUTTON -->

                <button type="button"
                        class="login-btn w-100"
                        onclick="runPipeline()">

                    Run Pipeline

                </button>

            </form>

            <!-- ANALYTICS SECTION -->

            <div class="analytics-container mt-5">

                <div class="analytics-card">

                    <h2>25</h2>

                    <p>Total Builds</p>

                </div>

                <div class="analytics-card">

                    <h2>92%</h2>

                    <p>Success Rate</p>

                </div>

                <div class="analytics-card">

                    <h2>5</h2>

                    <p>Failed Deployments</p>

                </div>

                <div class="analytics-card">

                    <h2>3.2s</h2>

                    <p>Avg Execution Time</p>

                </div>

            </div>

            <!-- RECENT ACTIVITY -->

            <div class="login-card p-4 mt-5">

                <h2 style="
                color:white;
                margin-bottom:25px;
                font-weight:600;
                ">

                    Recent Pipeline Activity

                </h2>

                <div class="activity-item">

                    Java Build Completed Successfully

                </div>

                <div class="activity-item">

                    Python Testing Failed

                </div>

                <div class="activity-item">

                     Production Deployment Completed

                </div>

                <div class="activity-item">

                    Security Validation Passed

                </div>

            </div>


            <!-- LIVE PIPELINE STATUS -->

            <div class="login-card p-4 mt-5">

                <h2 style="
                color:white;
                margin-bottom:25px;
                font-weight:600;
                ">

                    Live Pipeline Status

                </h2>

                <div class="pipeline-status success-status">

                    BUILD COMPLETED

                </div>

                <div class="pipeline-status success-status">

                    TESTING PASSED

                </div>

                <div class="pipeline-status warning-status">

                    SECURITY VERIFIED

                </div>

                <div class="pipeline-status deploy-status">

                    DEPLOYMENT SUCCESS

                </div>

            </div>

        </div>

    </div>

</div>

<script>

function runPipeline() {

    let code = document.getElementById("codeBox").value;

    if(
        code.includes("wrong") ||
        code.includes("error") ||
        code.includes("syntax") ||
        code.includes("undefined")
    ) {

        alert("❌ Build Failed : Invalid Code");

        return false;
    }

    if(
        code.includes("eval(") ||
        code.includes("os.system(")
    ) {

        alert("🚨 Security Threat Detected");

        return false;
    }

    document.getElementById("loadingBox").style.display = "block";

    document.getElementById("toastMessage").style.display = "none";

    setTimeout(function () {

        document.getElementById("toastMessage").style.display = "block";

    }, 2000);

    setTimeout(function () {

        document.getElementById("pipelineForm").submit();

    }, 3000);

}

</script>

</body>

</html>