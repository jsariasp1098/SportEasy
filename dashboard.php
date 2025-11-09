<?php
require_once __DIR__.'/includes/auth.php';
include_once __DIR__.'/includes/header.php';
require_once __DIR__.'/db/connection.php';
try {
  $totDirectivos = $pdo->query('SELECT COUNT(*) FROM directivo')->fetchColumn();
  $totJugadores = $pdo->query('SELECT COUNT(*) FROM jugador')->fetchColumn();
  $totEntrenadores = $pdo->query('SELECT COUNT(*) FROM entrenador')->fetchColumn();
  $totEquipos = $pdo->query('SELECT COUNT(*) FROM equipo')->fetchColumn();
} catch (Exception $e) {
  $totUsuarios = $totJugadores = $totEquipos = 0;
}
$user = $_SESSION['user']; $role = $_SESSION['role'];
?>
<div class="row"><div class="col-12"><h2 class="text-white">Bienvenido, <?=htmlspecialchars($user)?> (<?=htmlspecialchars($role)?>)</h2><p class="text-muted">Panel de control</p></div></div>
<div class="row g-3">
  <div class="col-md-3">
    <div class="card bg-secondary p-3 card-stats">
      <h5>Directivos</h5><h3>
        <?=htmlspecialchars($totDirectivos)?>
      </h3><a class="btn btn-sm btn-light" href="/crud/directivo.php">Gestionar Directivos</a>
    </div>
  </div>
  <div class="col-md-3">
    <div class="card bg-secondary p-3 card-stats">
      <h5>Jugadores</h5>
      <h3><?=htmlspecialchars($totJugadores)?></h3>
      <a class="btn btn-sm btn-light" href="/crud/jugador.php">Gestionar Jugadores</a>
    </div>
  </div>
  <div class="col-md-3">
    <div class="card bg-secondary p-3 card-stats">
      <h5>Entrenadores</h5>
      <h3><?=htmlspecialchars($totEntrenadores)?></h3>
      <a class="btn btn-sm btn-light" href="/crud/entrenador.php">Gestionar Entrenadores</a>
    </div>
  </div>
  <div class="col-md-3">
    <div class="card bg-secondary p-3 card-stats">
      <h5>Equipos</h5>
      <h3><?=htmlspecialchars($totEquipos)?></h3>
      <a class="btn btn-sm btn-light" href="/crud/equipo.php">Gestionar Equipos</a>
    </div>
  </div>
</div>
<?php include_once __DIR__.'/includes/footer.php'; ?>