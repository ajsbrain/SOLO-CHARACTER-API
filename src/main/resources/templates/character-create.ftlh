<!DOCTYPE html>
<html>
<head>
  <meta charset="UTF-8">
  <title>Add Character</title>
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
          <a class="nav-link active" href="/createForm">Add Character</a>
        </li>

        <li class="nav-item">
          <a class="nav-link" href="/about">About</a>
        </li>

      </ul>
    </div>

  </div>
</nav>

<div class="container my-4">

  <h1>Add a New Character</h1>


  <form action="/create" method="post">

    <div class="mb-3">
      <label class="form-label">Name</label>
      <input type="text" name="name" class="form-control" required>
    </div>

    <div class="mb-3">
      <label class="form-label">Universe</label>
      <input type="text" name="universe" class="form-control" required>
    </div>

  
   <div class="mb-3">
  <label class="form-label">Image URL</label>
  <input type="text" name="imageUrl" class="form-control">
</div>



    <div class="mb-3">
      <label class="form-label">Short Description</label>
      <textarea name="description" class="form-control"></textarea>
    </div>

    <button type="submit" class="btn btn-success">Submit</button>

  </form>

</div>

</body>
</html>