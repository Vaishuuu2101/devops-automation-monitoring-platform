<!DOCTYPE html>
<html>

<head>

    <title>Add Bug</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">

</head>

<body style="background:#0f172a; color:white;">

<div class="container mt-5">

    <div class="card bg-dark text-white p-5">

        <h1 class="mb-4">
              Add Bug
        </h1>

        <form action="../AddBugServlet" method="post">

            <div class="mb-3">

                <label>Bug Title</label>

                <input type="text"
                       name="bugTitle"
                       class="form-control">

            </div>

            <div class="mb-3">

                <label>Bug Description</label>

                <textarea name="bugDescription"
                          class="form-control"></textarea>

            </div>

            <div class="mb-3">

                <label>Priority</label>

                <select name="priority"
                        class="form-control">

                    <option>Low</option>

                    <option>Medium</option>

                    <option>High</option>

                </select>

            </div>

            <div class="mb-3">

                <label>Status</label>

                <select name="status"
                        class="form-control">

                    <option>Open</option>

                    <option>In Progress</option>

                    <option>Resolved</option>

                </select>

            </div>

            <button class="btn btn-danger">
                Save Bug
            </button>

        </form>

    </div>

</div>

</body>

</html>