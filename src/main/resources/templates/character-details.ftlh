<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Character Details</title>
  <meta name="viewport" content="width=device-width, initial-scale=1">

  <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
  <link rel="stylesheet" href="/style.css">
</head>

<body>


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
          <a class="nav-link" href="/about">About</a>
        </li>

      </ul>
    </div>

  </div>
</nav>

<div class="container my-4">

  
  <h1>${character.name}</h1>

 
  <img src="${character.imageUrl}"
     class="img-fluid mb-3"
     style="max-width:300px;"
     alt="${character.name}"
     onerror="this.src='https://via.placeholder.com/300x300'">

  
  <p><strong>Universe:</strong> ${character.universe}</p>

  
 
  <hr>

 

</div>

</body>
</html>