<?php
session_start();
// credenciales fijas (login local)
$fixed = [
  'admin' => ['pass'=>'123','role'=>'ADMIN'],
  'juan'  => ['pass'=>'5812','role'=>'ENTRENADOR'],
  'pedro' => ['pass'=>'7410','role'=>'JUGADOR'],
  'laura' => ['pass'=>'2580','role'=>'DIRECTIVO'],
  'tigre' => ['pass'=>'3333','role'=>'EQUIPO']
];
$err = '';
if ($_SERVER['REQUEST_METHOD'] === 'POST') {
  $user = $_POST['user'] ?? '';
  $pass = $_POST['pass'] ?? '';
  if (isset($fixed[$user]) && $fixed[$user]['pass'] === $pass) {
    $_SESSION['user'] = $user;
    $_SESSION['role'] = $fixed[$user]['role'];
    header('Location: /dashboard.php');
    exit;
  } else {
    $err = 'Usuario o contraseña incorrectos';
  }
}
include_once __DIR__.'/includes/header.php';
?>
<div class="row justify-content-center">
  <div class="col-md-4">
    <div class="card bg-dark text-white">
      <div class="card-body">
        <h5 class="card-title">Iniciar sesión - SportEasy</h5>
        <?php if ($err): ?><div class="alert alert-danger"><?=htmlspecialchars($err)?></div><?php endif; ?>
        <form method="post">
          <div class="mb-3"><label class="form-label">Usuario</label><input class="form-control" name="user" required></div>
          <div class="mb-3"><label class="form-label">Contraseña</label><input class="form-control" name="pass" type="password" required></div>
          <button class="btn btn-primary">Entrar</button>
        </form>
        <hr class="text-muted"><small>Credenciales: admin/123, juan/5812, pedro/7410, laura/2580, tigre/3333</small>
      </div>
    </div>
  </div>
</div>
<?php include_once __DIR__.'/includes/footer.php'; ?>