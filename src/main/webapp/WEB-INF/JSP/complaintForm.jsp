<%@ page contentType="text/html; charset=UTF-8" pageEncoding="UTF-8" %>
<%@ taglib prefix="c" uri="http://java.sun.com/jsp/jstl/core" %>
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8" />
    <meta name="viewport" content="width=device-width, initial-scale=1" />
    <title>Submit Complaint</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/css/bootstrap.min.css" rel="stylesheet"/>
</head>
<body class="bg-light">
<nav class="navbar navbar-expand-lg navbar-dark bg-primary">
  <div class="container">
    <a class="navbar-brand" href="/">Complaint System</a>
    <div class="collapse navbar-collapse">
      <ul class="navbar-nav ms-auto">
        <li class="nav-item"><a class="nav-link" href="/complaint">New Complaint</a></li>
        <li class="nav-item"><a class="nav-link" href="/complaints">All Complaints</a></li>
      </ul>
    </div>
  </div>
</nav>

<main class="container py-5">
  <div class="row justify-content-center">
    <div class="col-12 col-md-8 col-lg-6">
      <div class="card shadow-sm">
        <div class="card-header bg-white"><h5 class="mb-0">Submit a Complaint</h5></div>
        <div class="card-body">
          <form action="/submitComplaint" method="post" class="needs-validation" novalidate>
            <div class="mb-3">
              <label for="name" class="form-label">Name</label>
              <input type="text" class="form-control" id="name" name="name" value="${complaint.name}" required>
              <div class="invalid-feedback">Please enter your name.</div>
            </div>
            <div class="mb-3">
              <label for="email" class="form-label">Email</label>
              <input type="email" class="form-control" id="email" name="email" value="${complaint.email}" required>
              <div class="invalid-feedback">Please enter a valid email.</div>
            </div>
            <div class="row g-3">
              <div class="col-md-6">
                <label for="year" class="form-label">Year</label>
                <select id="year" name="year" class="form-select" required>
                  <option value="" ${empty complaint.year ? 'selected' : ''} disabled>Choose...</option>
                  <option ${complaint.year == 'First' ? 'selected' : ''}>First</option>
                  <option ${complaint.year == 'Second' ? 'selected' : ''}>Second</option>
                  <option ${complaint.year == 'Third' ? 'selected' : ''}>Third</option>
                  <option ${complaint.year == 'Fourth' ? 'selected' : ''}>Fourth</option>
                </select>
                <div class="invalid-feedback">Select your year.</div>
              </div>
              <div class="col-md-6">
                <label for="department" class="form-label">Department</label>
                <select id="department" name="department" class="form-select" required>
                  <option value="" ${empty complaint.department ? 'selected' : ''} disabled>Choose...</option>
                  <option ${complaint.department == 'CSE' ? 'selected' : ''}>CSE</option>
                  <option ${complaint.department == 'ECE' ? 'selected' : ''}>ECE</option>
                  <option ${complaint.department == 'EEE' ? 'selected' : ''}>EEE</option>
                  <option ${complaint.department == 'MECH' ? 'selected' : ''}>MECH</option>
                  <option ${complaint.department == 'CIVIL' ? 'selected' : ''}>CIVIL</option>
                </select>
                <div class="invalid-feedback">Select your department.</div>
              </div>
            </div>
            <div class="mb-3 mt-3">
              <label for="rollNumber" class="form-label">Roll Number</label>
              <input type="text" class="form-control" id="rollNumber" name="rollNumber" value="${complaint.rollNumber}" required>
              <div class="invalid-feedback">Please enter your roll number.</div>
            </div>
            <div class="mb-3">
              <label for="description" class="form-label">Description</label>
              <textarea class="form-control" id="description" name="description" rows="5" required>${complaint.description}</textarea>
              <div class="invalid-feedback">Please add a description.</div>
            </div>
            <div class="d-grid">
              <button type="submit" class="btn btn-primary">Submit</button>
            </div>
          </form>
        </div>
      </div>
    </div>
  </div>
</main>
<script>
(()=>{
  const forms = document.querySelectorAll('.needs-validation');
  Array.from(forms).forEach(form=>{
    form.addEventListener('submit',e=>{
      if(!form.checkValidity()){ e.preventDefault(); e.stopPropagation(); }
      form.classList.add('was-validated');
    },false);
  });
})();
</script>
<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.3/dist/js/bootstrap.bundle.min.js"></script>
</body>
</html>
