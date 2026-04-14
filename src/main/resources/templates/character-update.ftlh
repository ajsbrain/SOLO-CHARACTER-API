<!DOCTYPE html>
<html>
<head>
    <meta charset="UTF-8">
    <title>Update Character</title>
    <meta name="viewport" content="width=device-width, initial-scale=1">

    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.2/dist/css/bootstrap.min.css" rel="stylesheet">
    <link rel="stylesheet" href="/style.css">
</head>

<body>

<!-- NAVBAR -->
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

    <h1>Update Character</h1>

    <!-- IMPORTANT: POST must match controller -->
    <form action="/update" method="post">

        <!-- hidden ID (required for update) -->
        <input type="hidden" name="id" value="${character.id}">

        <div class="mb-3">
            <label class="form-label">Name</label>
            <input type="text"
                   name="name"
                   value="${character.name}"
                   class="form-control"
                   required>
        </div>

        <div class="mb-3">
            <label class="form-label">Universe</label>
            <input type="text"
                   name="universe"
                   value="${character.universe}"
                   class="form-control"
                   required>
        </div>
<div class="mb-3">
  <label class="form-label">Image URL</label>
  <input type="text" name="imageUrl"
         value="${character.imageUrl}"
         class="form-control">
</div>
        <button type="submit" class="btn btn-warning">
            Update Character
        </button>

    </form>

    <br>

    <!-- safe navigation -->
    <a href="/characters/view/${character.id}" class="btn btn-secondary">
        Cancel
    </a>

</div>

</body>
</html>