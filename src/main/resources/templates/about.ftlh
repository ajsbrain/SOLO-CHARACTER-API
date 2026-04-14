<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>About</title>
  <meta name="viewport" content="width=device-width, initial-scale=1">

  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <link rel="stylesheet" href="/style.css">
</head>

<body>

<!-- NAVBAR FIXED -->
<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
  <div class="container">

    <a class="navbar-brand" href="/characters/view">Character Gallery</a>

    <div class="collapse navbar-collapse">
      <ul class="navbar-nav ms-auto">

        <li class="nav-item">
          <a class="nav-link" href="/characters/view">Home</a>
        </li>

        <li class="nav-item">
          <a class="nav-link" href="/createForm">Add Character</a>
        </li>

        <li class="nav-item">
          <a class="nav-link active" href="/about">About</a>
        </li>

      </ul>
    </div>

  </div>
</nav>

<div class="container my-4">

  <h1>About This Website</h1>

  <img src="https://wallpaperaccess.com/full/2536773.jpg"
       class="img-fluid mb-3"
       style="max-width:300px;">

  <p>
    This website is a Spring Boot MVC application built using FreeMarker templates.
    It displays fictional characters stored in a PostgreSQL database and allows users to
    create, update, view, and delete characters.
  </p>

  <hr>

  

</div>

</body>
</html>