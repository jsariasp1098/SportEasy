<?php
$user = $_SESSION['user'] ?? null;
$role = $_SESSION['role'] ?? null;
?>
<nav class="navbar navbar-expand-lg navbar-dark bg-primary fixed-top">
  <div class="container-fluid">
    <a class="navbar-brand" href="/dashboard.php">SportEasy</a>
    <button class="navbar-toggler" type="button" data-bs-toggle="collapse" data-bs-target="#navbarsExample07">
      <span class="navbar-toggler-icon"></span>
    </button>
    <div class="collapse navbar-collapse" id="navbarsExample07">
      <ul class="navbar-nav me-auto mb-2 mb-lg-0">
        <?php if ($role === 'ADMIN'): ?>
          <li class="nav-item"><a class="nav-link" href="/crud/admin.php">Administradores</a></li>
        <?php endif; ?>
        <?php if ($role === 'ADMIN' || $role === 'ENTRENADOR'): ?>
          <li class="nav-item"><a class="nav-link" href="/crud/entrenador.php">Entrenadores</a></li>
        <?php endif; ?>
        <?php if ($role === 'ADMIN' || $role === 'JUGADOR'): ?>
          <li class="nav-item"><a class="nav-link" href="/crud/jugador.php">Jugadores</a></li>
        <?php endif; ?>
        <?php if ($role === 'ADMIN' || $role === 'DIRECTIVO'): ?>
          <li class="nav-item"><a class="nav-link" href="/crud/directivo.php">Directivos</a></li>
        <?php endif; ?>
        <li class="nav-item"><a class="nav-link" href="/crud/equipo.php">Equipos</a></li>
      </ul>
      <div class="d-flex">
        <?php if ($user): ?>
          <span class="navbar-text me-3">Usuario: <?=htmlspecialchars($user)?> (<?=htmlspecialchars($role)?>)</span>
          <a class="btn btn-outline-light btn-sm" href="/logout.php">Cerrar sesión</a>
        <?php else: ?>
          <a class="btn btn-outline-light btn-sm" href="/login.php">Entrar</a>
        <?php endif; ?>
      </div>
    </div>
  </div>
</nav>