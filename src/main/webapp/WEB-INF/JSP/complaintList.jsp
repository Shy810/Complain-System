<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Complaints</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"/>
</head>
<body class="bg-light">
<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
  <div class="container">
    <a class="navbar-brand" href="/">Complaint System</a>
    <div class="collapse navbar-collapse">
      <ul class="navbar-nav ms-auto">
        <li class="nav-item"><a class="nav-link" href="/">New Complaint</a></li>
        <li class="nav-item"><a class="nav-link active" href="/complaints">All Complaints</a></li>
      </ul>
    </div>
  </div>
</nav>

<main class="container py-5">
  <div class="row">
    <div class="col-12">
      <div class="card shadow-sm">
        <div class="card-header bg-white d-flex justify-content-between align-items-center">
          <h5 class="mb-0">Complaints</h5>
          <a href="/" class="btn btn-sm btn-outline-primary">+ New</a>
        </div>
        <div class="card-body">
          <c:choose>
            <c:when test="${empty complaints}">
              <div class="alert alert-info mb-0">No complaints submitted yet.</div>
            </c:when>
            <c:otherwise>
              <div class="table-responsive">
                <table class="table table-striped align-middle">
                  <thead>
                    <tr>
                      <th scope="col">Name</th>
                      <th scope="col">Email</th>
                      <th scope="col">Year</th>
                      <th scope="col">Department</th>
                      <th scope="col">Roll No.</th>
                      <th scope="col">Description</th>
                      <th scope="col">Submitted At</th>
                    </tr>
                  </thead>
                  <tbody>
                    <c:forEach var="c" items="${complaints}">
                      <tr>
                        <td>${c.name}</td>
                        <td><a href="mailto:${c.email}">${c.email}</a></td>
                        <td>${c.year}</td>
                        <td>${c.department}</td>
                        <td>${c.rollNumber}</td>
                        <td style="white-space: pre-wrap;">${c.description}</td>
                        <td>${c.submittedAt}</td>
                      </tr>
                    </c:forEach>
                  </tbody>
                </table>
              </div>
            </c:otherwise>
          </c:choose>
        </div>
      </div>
    </div>
  </div>
</main>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
