<!DOCTYPE html>
<html>

<head>

    <title>Add Project</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

</head>

<body style="background:#0f172a; color:white;">

<div class="container mt-5">

    <div class="card bg-dark text-white p-5">

        <h1 class="mb-4">
            Add New Project
        </h1>

        <form action="../AddProjectServlet" method="post">

            <div class="mb-3">

                <label>Project Name</label>

                <input type="text"
                       name="projectName"
                       class="form-control">

            </div>

            <div class="mb-3">

                <label>Project Description</label>

                <textarea name="projectDescription"
                          class="form-control"></textarea>

            </div>

            <div class="mb-3">

                <label>Project Status</label>

                <select name="projectStatus"
                        class="form-control">

                    <option>Pending</option>

                    <option>In Progress</option>

                    <option>Completed</option>

                </select>

            </div>

            <button class="btn btn-primary">
                Save Project
            </button>

        </form>

    </div>

</div>

</body>

</html>