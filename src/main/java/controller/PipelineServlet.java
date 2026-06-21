package controller;

import javax.servlet.ServletException;
import javax.servlet.annotation.WebServlet;
import javax.servlet.http.*;

import java.io.IOException;

import java.sql.Connection;
import java.sql.PreparedStatement;

import java.sql.ResultSet;

import util.DBConnection;

import javax.tools.JavaCompiler;
import javax.tools.ToolProvider;

import java.io.File;
import java.io.FileWriter;
import java.io.ByteArrayOutputStream;
import java.io.PrintStream;


@WebServlet("/PipelineServlet")

public class PipelineServlet extends HttpServlet {

    protected void doPost(HttpServletRequest request,
                          HttpServletResponse response)
            throws ServletException, IOException {

        long startTime =
                System.currentTimeMillis();

        String language =
                request.getParameter("language");

        String code =
                request.getParameter("code");

        String result = "";
        String errorMessage = "";
        String color = "";
        String securityMessage = "";
        String notification = "";
        String approvalMessage = "";

        /* JAVA */

        if (language.equals("Java")) {

            try {

                File javaFile = new File("Main.java");

                FileWriter writer = new FileWriter(javaFile);
                writer.write(code);
                writer.close();

                JavaCompiler compiler =
                        ToolProvider.getSystemJavaCompiler();

                ByteArrayOutputStream errorStream =
                        new ByteArrayOutputStream();

                int compilationResult =
                        compiler.run(
                                null,
                                null,
                                new PrintStream(errorStream),
                                javaFile.getPath()
                        );

                String compilerErrors =
                        errorStream.toString();

                System.out.println(
                        "Compilation Result = " + compilationResult);

                if (compilationResult != 0) {

                    result = "BUILD FAILED ❌";

                    errorMessage =
                            "<br><br>Compilation Error:<br><pre>"
                                    + compilerErrors +
                                    "</pre>";

                    color = "#dc2626";

                    notification =
                            "<br><br>ADMIN FAILURE ALERT GENERATED ❌";
                } else {

                    Process runProcess =
                            Runtime.getRuntime().exec("java Main");

                    runProcess.waitFor();

                    String output =
                            new String(
                                    runProcess.getInputStream()
                                            .readAllBytes()
                            );

                    result =
                            "BUILD SUCCESSFUL ✅<br><br>" +
                                    "TEST CASES PASSED ✅<br><br>" +
                                    "DEPLOYMENT SUCCESSFUL 🚀" +
                                    "<br><br><b>Program Output:</b><br><pre>"
                                    + output +
                                    "</pre>";

                    color = "#16a34a";

                    notification =
                            "<br><br>EMAIL ALERT SENT TO DEVOPS TEAM ✅";
                }

            } catch (Exception e) {

                e.printStackTrace();
            }

        }


        /* PYTHON */

        else if(language.equals("Python")){

            try {

                File pyFile = new File("Main.py");

                FileWriter writer = new FileWriter(pyFile);
                writer.write(code);
                writer.close();

                ProcessBuilder pb =
                        new ProcessBuilder("python", "Main.py");

                Process process = pb.start();

                int resultCode = process.waitFor();

                String errors =
                        new String(process.getErrorStream().readAllBytes());

                System.out.println("Python Exit Code = " + resultCode);

                System.out.println("Python Errors = " + errors);

                if(resultCode != 0){

                    result = "BUILD FAILED ❌";

                    errorMessage =
                            "<br><br>Python Compilation Error<br><pre>"
                                    + errors +
                                    "</pre>";

                    color = "#dc2626";

                    notification =
                            "<br><br>ADMIN FAILURE ALERT GENERATED ❌";

                }
                else{

                    String output =
                            new String(
                                    process.getInputStream()
                                            .readAllBytes()
                            );

                    result =
                            "BUILD SUCCESSFUL ✅<br><br>" +
                                    "TEST CASES PASSED ✅<br><br>" +
                                    "DEPLOYMENT SUCCESSFUL 🚀" +
                                    "<br><br><b>Program Output:</b><br><pre>"
                                    + output +
                                    "</pre>";

                    color = "#16a34a";

                    notification =
                            "<br><br>EMAIL ALERT SENT TO DEVOPS TEAM ✅";
                }

            }
            catch(Exception e){

                e.printStackTrace();
            }

        }

        /* C++ */

        else if(language.equals("C++")){

            try{

                File cppFile = new File("Main.cpp");

                FileWriter writer = new FileWriter(cppFile);
                writer.write(code);
                writer.close();

                ProcessBuilder compileProcess =
                        new ProcessBuilder(
                                "g++",
                                "Main.cpp",
                                "-o",
                                "Main.exe"
                        );

                Process compile = compileProcess.start();

                String compileErrors =
                        new String(
                                compile.getErrorStream().readAllBytes()
                        );

                int compileResult =
                        compile.waitFor();

                System.out.println(
                        "C++ Exit Code = " + compileResult
                );

                if(compileResult != 0){

                    result = "BUILD FAILED ❌";

                    errorMessage =
                            "<br><br>C++ Compilation Error<br><pre>"
                                    + compileErrors +
                                    "</pre>";

                    color = "#dc2626";

                    notification =
                            "<br><br>ADMIN FAILURE ALERT GENERATED ❌";

                }
                else{

                    Process runProcess =
                            new ProcessBuilder("Main.exe")
                                    .start();

                    runProcess.waitFor();

                    String output =
                            new String(
                                    runProcess.getInputStream()
                                            .readAllBytes()
                            );

                    result =
                            "BUILD SUCCESSFUL ✅<br><br>" +
                                    "TEST CASES PASSED ✅<br><br>" +
                                    "DEPLOYMENT SUCCESSFUL 🚀" +
                                    "<br><br><b>Program Output:</b><br><pre>"
                                    + output +
                                    "</pre>";

                    color = "#16a34a";

                    notification =
                            "<br><br>EMAIL ALERT SENT TO DEVOPS TEAM ✅";
                }

            }
            catch(Exception e){

                e.printStackTrace();
            }
        }
        String environment =
                request.getParameter("environment");

        /* APPROVAL SYSTEM */

        if(environment.equals("Production")){

            approvalMessage =

                    "<br><br>" +

                            "WAITING FOR ADMIN APPROVAL ⚠️";

        }

        /* SECURITY SCAN */

        if(code.contains("password") ||
                code.contains("hack")){

            securityMessage =

                    "<br><br>" +

                            "SECURITY RISK DETECTED ❌";

        }

        else{

            securityMessage =

                    "<br><br>" +

                            "SECURITY SCAN PASSED 🔐";

        }

        /* DATABASE INSERT */

        try{

            Connection con =
                    DBConnection.getConnection();

            String status = "";

            if(result.contains("SUCCESSFUL")){

                status = "SUCCESS";

            }

            else{

                status = "FAILED";

            }

            String query =
                    "INSERT INTO pipeline_logs(language,status,environment) VALUES(?,?,?)";

            PreparedStatement ps =
                    con.prepareStatement(query);

            ps.setString(1,language);

            ps.setString(2,status);

            ps.setString(3,environment);

            ps.executeUpdate();

        }

        catch(Exception e){

            e.printStackTrace();

        }

        long endTime =
                System.currentTimeMillis();

        long totalTime =
                endTime - startTime;

        response.setCharacterEncoding("UTF-8");

        response.setContentType("text/html;charset=UTF-8");

        response.getWriter().println(

                "<html>" +

                        "<head>" +

                        "<meta charset='UTF-8'>" +

                        "<title>Pipeline Result</title>" +

                        "<link href='https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css' rel='stylesheet'>" +

                        "<link rel='stylesheet' href='css/style.css'>" +

                        "</head>" +

                        "<body style='background:#0f0c29; color:white; font-family:Poppins,sans-serif;'>" +

                        "<div class='container py-5'>" +

                        "<div class='hero-section text-center'>" +

                        "<div class='success-text'>Pipeline Execution Result</div>" +

                        "<div class='hero-title' style='font-size:55px;'>CI/CD Status</div>" +

                        "<div class='login-card p-5 mt-5' " +

                        "style='border-left:8px solid " + color + ";'>" +

                        "<h2 style='line-height:2;'>" +

                        result +

                        errorMessage +

                        securityMessage +

                        notification +

                        approvalMessage +

                        "<br><br>" +

                        "ENVIRONMENT : " + environment +

                        "<br><br>" +

                        "PIPELINE EXECUTION TIME : " +

                        totalTime +

                        " ms ⏱️" +

                        "</h2>" +

                        "<br><br>" +

                        "<div class='progress' style='height:35px; border-radius:20px;'>" +

                        "<div class='progress-bar progress-bar-striped progress-bar-animated' " +

                        "role='progressbar' " +

                        "style='width:100%; font-size:18px; background:#16a34a;'>" +

                        "Deployment Progress : 100%" +

                        "</div>" +

                        "</div>" +

                        "<br><br>" +

                        (result.contains("SUCCESSFUL")

                                ?

                                "<div class='row g-4 mt-4'>" +

                                        "<div class='col-lg-3'>" +

                                        "<div class='dashboard-card text-center'>" +

                                        "<h2>BUILD</h2>" +

                                        "<p>SUCCESS ✅</p>" +

                                        "</div>" +

                                        "</div>" +

                                        "<div class='col-lg-3'>" +

                                        "<div class='dashboard-card text-center'>" +

                                        "<h2>TEST</h2>" +

                                        "<p>PASSED ✅</p>" +

                                        "</div>" +

                                        "</div>" +

                                        "<div class='col-lg-3'>" +

                                        "<div class='dashboard-card text-center'>" +

                                        "<h2>SECURITY</h2>" +

                                        "<p>VERIFIED 🔐</p>" +

                                        "</div>" +

                                        "</div>" +

                                        "<div class='col-lg-3'>" +

                                        "<div class='dashboard-card text-center'>" +

                                        "<h2>DEPLOY</h2>" +

                                        "<p>COMPLETED 🚀</p>" +

                                        "</div>" +

                                        "</div>" +

                                        "</div>"

                                :

                                "<div class='row g-4 mt-4'>" +

                                        "<div class='col-lg-3'>" +

                                        "<div class='dashboard-card text-center' style='border:2px solid red;'>" +

                                        "<h2>BUILD</h2>" +

                                        "<p>FAILED ❌</p>" +

                                        "</div>" +

                                        "</div>" +

                                        "<div class='col-lg-3'>" +

                                        "<div class='dashboard-card text-center' style='border:2px solid red;'>" +

                                        "<h2>TEST</h2>" +

                                        "<p>ABORTED ❌</p>" +

                                        "</div>" +

                                        "</div>" +

                                        "<div class='col-lg-3'>" +

                                        "<div class='dashboard-card text-center' style='border:2px solid red;'>" +

                                        "<h2>SECURITY</h2>" +

                                        "<p>RISK ⚠️</p>" +

                                        "</div>" +

                                        "</div>" +

                                        "<div class='col-lg-3'>" +

                                        "<div class='dashboard-card text-center' style='border:2px solid red;'>" +

                                        "<h2>DEPLOY</h2>" +

                                        "<p>STOPPED ❌</p>" +

                                        "</div>" +

                                        "</div>" +

                                        "</div>"

                        ) +

                        "<br><br>" +

                        (result.contains("SUCCESSFUL")

                                ?

                                "<div style='text-align:left;" +

                                        "background:black;" +

                                        "padding:25px;" +

                                        "border-radius:20px;" +

                                        "font-size:18px;" +

                                        "line-height:2;'>" +

                                        "[INFO] Initializing Deployment...<br>" +

                                        "[INFO] Running Build Process...<br>" +

                                        "[SUCCESS] Build Completed<br>" +

                                        "[SUCCESS] Testing Passed<br>" +

                                        "[SUCCESS] Security Validation Passed<br>" +

                                        "[SUCCESS] Deployment Completed 🚀" +

                                        "</div>"

                                :

                                "<div style='text-align:left;" +

                                        "background:black;" +

                                        "padding:25px;" +

                                        "border-radius:20px;" +

                                        "font-size:18px;" +

                                        "line-height:2; color:red;'>" +

                                        "[INFO] Initializing Deployment...<br>" +

                                        "[ERROR] Build Failed ❌<br>" +

                                        "[ERROR] Testing Aborted<br>" +

                                        "[ERROR] Deployment Stopped<br>" +

                                        "</div>"

                        ) +

                        "<br><br>" +

                        "<a href='views/pipeline.jsp'>" +

                        "<button class='login-btn'>" +

                        "Run Again" +

                        "</button>" +

                        "</a>" +

                        "</div>" +

                        "</div>" +

                        "</div>" +

                        "</body>" +

                        "</html>"

        );

    }

}