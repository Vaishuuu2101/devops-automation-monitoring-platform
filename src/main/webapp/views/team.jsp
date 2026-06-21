<%@ page import="java.sql.*" %>
<%@ page import="util.DBConnection" %>

<!DOCTYPE html>
<html>

<head>

    <title>Team Management</title>

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css"
          rel="stylesheet">

    <link rel="stylesheet"
          href="../css/style.css">

</head>

<body>

<div class="container py-5">

    <div class="hero-section text-center">

        <div class="success-text">
            Team Management
        </div>

        <div class="hero-title"
             style="font-size:60px;">

            DevOps Team Portal

        </div>

    </div>

    <!-- ADD MEMBER FORM -->

    <div class="login-card p-5 mt-5">

        <form method="post">

            <div class="mb-4">

                <label class="mb-2"
                       style="font-size:20px;">

                    Member Name

                </label>

                <input type="text"
                       name="member_name"
                       class="form-control"
                       required>

            </div>

            <div class="mb-4">

                <label class="mb-2"
                       style="font-size:20px;">

                    Role

                </label>

                <select name="role"
                        class="form-select">

                    <option>Developer</option>

                    <option>Tester</option>

                    <option>DevOps Engineer</option>

                    <option>Project Manager</option>

                </select>

            </div>

            <div class="mb-4">

                <label class="mb-2"
                       style="font-size:20px;">

                    Assigned Project

                </label>

                <input type="text"
                       name="assigned_project"
                       class="form-control"
                       required>

            </div>

            <button class="login-btn w-100">

                Add Team Member

            </button>

        </form>

    </div>

    <br><br>

    <%

        String member =
                request.getParameter("member_name");

        String role =
                request.getParameter("role");

        String project =
                request.getParameter("assigned_project");

        if(member != null){

            try{

                Connection con =
                        DBConnection.getConnection();

                String query =
                        "INSERT INTO team(member_name,role,assigned_project) VALUES(?,?,?)";

                PreparedStatement ps =
                        con.prepareStatement(query);

                ps.setString(1,member);

                ps.setString(2,role);

                ps.setString(3,project);

                ps.executeUpdate();

            }

            catch(Exception e){

                out.println(e);

            }

        }

    %>

    <!-- TEAM TABLE -->

    <div class="login-card p-4">

        <table class="table table-dark table-bordered table-hover">

            <thead>

            <tr>

                <th>ID</th>

                <th>Member Name</th>

                <th>Role</th>

                <th>Assigned Project</th>

            </tr>

            </thead>

            <tbody>

            <%

                try{

                    Connection con =
                            DBConnection.getConnection();

                    String query =
                            "SELECT * FROM team ORDER BY id DESC";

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
                    <%= rs.getString("member_name") %>
                </td>

                <td>
                    <%= rs.getString("role") %>
                </td>

                <td>
                    <%= rs.getString("assigned_project") %>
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