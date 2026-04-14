<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Character Gallery</title>
  <meta name="viewport" content="width=device-width, initial-scale=1">

  
  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">

 
  <link rel="stylesheet" href="/style.css">
</head>

<body>


<nav class="navbar navbar-expand-lg navbar-dark bg-dark">
  <div class="container">

    <a class="navbar-brand" href="/characters/view">Character Gallery</a>

    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navMenu">
      <span class="navbar-toggler-icon"></span>
    </button>

    <div class="collapse navbar-collapse" id="navMenu">
      <ul class="navbar-nav ms-auto">

        <li class="nav-item">
          <a class="nav-link active" href="/characters/view">Home</a>
        </li>

        <li class="nav-item">
          <a class="nav-link" href="/createForm">Add Character</a>
        </li>

        <li class="nav-item">
          <a class="nav-link" href="/about">About</a>
        </li>

      </ul>
    </div>

  </div>
</nav>

<div class="container my-4">

  <h1 class="text-center mb-4">Fictional Character Gallery</h1>


  <div class="row">

    <#list characterList as character>

      <div class="col-md-4 mb-4">
        <div class="card h-100">

       
          <img src="${character.imageUrl}"
     class="card-img-top"
     alt="${character.name}"
     onerror="this.src='https://via.placeholder.com/300x200'">

          <div class="card-body">

            <h5 class="card-title">${character.name}</h5>

            <p class="card-text">
              Universe: ${character.universe}
            </p>

            <a href="/characters/view/${character.id}"
               class="btn btn-primary">
              View Details
            </a>

            <a href="/updateForm/${character.id}"
               class="btn btn-warning mt-2">
              Edit
            </a>

            <a href="/delete/${character.id}"
               class="btn btn-danger mt-2">
              Delete
            </a>

          </div>
        </div>
      </div>

    </#list>

  </div>

</div>


<script src="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/js/bootstrap.bundle.min.js"></script>

</body>
</html>