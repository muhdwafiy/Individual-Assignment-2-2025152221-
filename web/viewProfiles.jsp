
<%@page import="java.sql.*"%>
<%@page import="util.DBConnection"%>
<%@page contentType="text/html" pageEncoding="UTF-8"%>

<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>View Student Profiles</title>

    <!-- Bootstrap CSS -->
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet">
</head>

<body class="bg-light">

    <div class="container mt-5">

        <div class="card shadow">

            <div class="card-header bg-primary text-white">
                <h3 class="mb-0">All Student Profiles</h3>
            </div>

            <div class="card-body">

                <a href="index.html" class="btn btn-secondary mb-3">
                    Back to Home
                </a>
               
            <form action="viewProfiles.jsp" method="get" class="row g-2 mb-4">

                <div class="col-md-6">
                    <input type="text"
                           name="studentID"
                           class="form-control"
                           placeholder="Enter Student ID">
                </div>

                <div class="col-md-3">
                    <button type="submit" class="btn btn-primary w-100">
                        Search
                    </button>
                </div>

                <div class="col-md-3">
                    <a href="viewProfiles.jsp?showAll=true" class="btn btn-secondary w-100">
                        Show All
                    </a>
                </div>

            </form>


                <div class="table-responsive">

                    <table class="table table-bordered table-striped table-hover">

                        <thead class="table-dark">
                            <tr>
                                <th>Student ID</th>
                                <th>Name</th>
                                <th>Programme</th>
                                <th>Email</th>
                                <th>Hobbies</th>
                                <th>Introduction</th>
                            </tr>
                        </thead>

                        <tbody>
                  
                        <%
                            Connection conn = null;
                            PreparedStatement ps = null;
                            ResultSet rs = null;

                            String studentID = request.getParameter("studentID");
                            String showAll = request.getParameter("showAll");

                            boolean found = false;
                            boolean searchRequested = studentID != null
                                    && !studentID.trim().isEmpty();
                            boolean showAllRequested = "true".equals(showAll);

                            try {
                                if (searchRequested || showAllRequested) {

                                    conn = DBConnection.getConnection();

                                    String sql;

                                    if (searchRequested) {
                                        sql = "SELECT * FROM Profile WHERE studentID = ?";
                                        ps = conn.prepareStatement(sql);
                                        ps.setString(1, studentID.trim());
                                    } else {
                                        sql = "SELECT * FROM Profile";
                                        ps = conn.prepareStatement(sql);
                                    }

                                    rs = ps.executeQuery();

                                    while (rs.next()) {
                                        found = true;
                        %>
                        <tr>
                            <td><%= rs.getString("studentID") %></td>
                            <td><%= rs.getString("name") %></td>
                            <td><%= rs.getString("programme") %></td>
                            <td><%= rs.getString("email") %></td>
                            <td><%= rs.getString("hobbies") %></td>
                            <td><%= rs.getString("introduction") %></td>
                        </tr>
                        <%
                                    }

                                    if (!found) {
                        %>
                        <tr>
                            <td colspan="6" class="text-center text-danger">
                                No student profile found.
                            </td>
                        </tr>
                        <%
                                    }

                                } else {
                        %>
                        <tr>
                            <td colspan="6" class="text-center text-muted">
                                Please search for a Student ID or click Show All to display profiles.
                            </td>
                        </tr>
                        <%
                                }

                            } catch (SQLException e) {
                        %>
                        <tr>
                            <td colspan="6" class="text-danger">
                                Error retrieving profiles: <%= e.getMessage() %>
                            </td>
                        </tr>
                        <%
                            } finally {
                                try {
                                    if (rs != null) rs.close();
                                    if (ps != null) ps.close();
                                    if (conn != null) conn.close();
                                } catch (SQLException e) {
                                    out.println(e.getMessage());
                                }
                            }
                        %>
                        </tbody>

                    </table>

                </div>

            </div>

            <div class="card-footer text-muted text-center">
                CSC584 Profile Student System
            </div>

        </div>

    </div>

    <!-- Bootstrap JavaScript -->
    <script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>
