<?php
require_once __DIR__ . '/../includes/auth.php';
require_once __DIR__ . '/../db/connection.php';
include_once __DIR__ . '/../includes/header.php';
$action = $_POST['action'] ?? ''; $msg='';
if ($_SERVER['REQUEST_METHOD']==='POST') {
  if ($action==='add') {
    $stmt = $pdo->prepare('INSERT INTO usuarios (identificacion, primerNombre, primerApellido, email, contraseña) VALUES (?, ?, ?, ?, ?)');
    $stmt->execute([
      $_POST['identificacion'],
      $_POST['nombre'],
      $_POST['apellido'],
      $_POST['email'],
      $_POST['contraseña']]); 
    $msg='Usuario agregado';
  } elseif ($action==='edit') {
    $id=(int)$_POST['id']; 
    $stmt=$pdo->prepare('UPDATE usuarios SET primerNombre=?, primerApellido=?, email=?, contraseña=? WHERE idUsuario=?'); 
    $stmt->execute([$_POST['nombre'],$_POST['apellido'],$_POST['email'],$_POST['contraseña'],$id]); 
    $msg='Usuario actualizado';
  } elseif ($action==='delete') { 
    $id=(int)$_POST['id']; 
    $pdo->prepare('DELETE FROM usuarios WHERE idUsuario=?')->execute([$id]); 
    $msg='Usuario eliminado'; 
  }
}
$rows = $pdo->query('
    SELECT 
        j.idUsuario,
        j.posicion,
        j.dorsal,
        u.identificacion,
        u.primerNombre,
        u.primerApellido,
        u.email,
        u.`contraseña`
    FROM jugador j
    JOIN usuarios u ON j.idUsuario = u.idUsuario
')->fetchAll();
?>
<div class="row">
  <div class="col-12">
    <h3 class="text-white">Jugadores</h3>
    <?php if($msg){ ?>
      <div class="alert alert-info"><?=htmlspecialchars($msg)?>
      </div><?php } ?>
    <button class="btn btn-success mb-2" data-bs-toggle="modal" data-bs-target="#modalAdd">Agregar Jugador</button>
    <table id="tbl" class="display" style="width:100%">
      <thead>
        <tr>
          <th>ID</th>
          <th>Identificación</th>
          <th>Nombre</th>
          <th>Apellido</th>
          <th>Email</th>
          <th>Posicion</th>
          <th>Dorsal</th>
          <th>Acciones</th>
        </tr>
      </thead>
      <tbody>
        <?php foreach($rows as $r){ 
          ?><tr>
            <td><?=htmlspecialchars($r['idUsuario'])?></td>
            <td><?=htmlspecialchars($r['identificacion'])?></td>
            <td><?=htmlspecialchars($r['primerNombre'])?></td>
            <td><?=htmlspecialchars($r['primerApellido'])?></td>
            <td><?=htmlspecialchars($r['email'])?></td>
            <td><?=htmlspecialchars($r['posicion'])?></td>
            <td><?=htmlspecialchars($r['dorsal'])?></td>
            <td><button class="btn btn-sm btn-primary" 
                  onclick="openEdit(
                    <?= $r['idUsuario'] ?>,
                    '<?= addslashes($r['primerNombre']) ?>',
                    '<?= addslashes($r['primerApellido']) ?>',
                    '<?= addslashes($r['email']) ?>',
                    '<?= addslashes($r['contraseña']) ?>'                    
                  )">Editar</button>
            <form style="display:inline" method="post" onsubmit="return confirm('Eliminar?');">
              <input type="hidden" name="id" value="<?= $r['idUsuario'] ?>">
              <input type="hidden" name="action" value="delete">
              <button class="btn btn-sm btn-danger">Eliminar</button>
            </form></td>
          </tr>
        <?php } ?>
      </tbody>
    </table>
  </div>
</div>
  <!-- modals omitted for brevity (same as earlier); include simple modal for add/edit below --> 
  <div class="modal fade" id="modalAdd" tabindex="-1">
    <div class="modal-dialog">
      <form method="post" class="modal-content">
        <input type="hidden" name="action" value="add">
        <div class="modal-header"><h5 class="modal-title">Agregar usuario</h5><button type="button" class="btn-close" data-bs-dismiss="modal"></button></div>
          <div class="modal-body">
            <div class="mb-3">
            <label class="form-label">Identificacion</label>
            <input class="form-control" name="identificacion" required>
            </div>
            <div class="mb-3">
            <label class="form-label">Nombre</label>
            <input class="form-control" name="nombre" required>
            </div>
          <div class="mb-3">
            <label class="form-label">Apellido</label>
            <input class="form-control" name="apellido" required>
          </div>
          <div class="mb-3">
            <label class="form-label">Email</label>
            <input class="form-control" name="email" type="email" required>
          </div>
          <div class="mb-3">
            <label class="form-label">Contraseña</label>
            <input class="form-control" name="contraseña" required>
          </div>                    
        </div>
        <div class="modal-footer">
          <button class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
          <button class="btn btn-primary">Guardar</button>
        </div>
    </form>
  </div>
</div>

<div class="modal fade" id="modalEdit" tabindex="-1">
  <div class="modal-dialog">
    <form method="post" class="modal-content">
      <input type="hidden" name="action" value="edit">
      <input type="hidden" name="id" id="edit_id">
      <div class="modal-header">
        <h5 class="modal-title">Editar usuario</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body">
        <div class="mb-3">
          <label class="form-label">Nombre</label>
          <input class="form-control" name="nombre" id="edit_nombre" required>
        </div>
        <div class="mb-3">
          <label class="form-label">Apellido</label>
          <input class="form-control" name="apellido" id="edit_apellido" required>
        </div>
        <div class="mb-3">
          <label class="form-label">Email</label>
          <input class="form-control" name="email" type="email" id="edit_email" required>
        </div>
        <div class="mb-3">
          <label class="form-label">Contraseña</label>
          <input class="form-control" type="password" name="contraseña" id="edit_contraseña" required>
        </div>        
      </div>
      <div class="modal-footer">
        <button class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
        <button class="btn btn-primary">Guardar</button>
      </div>
    </form>
  </div>
</div>

<?php include_once __DIR__ . '/../includes/footer.php'; ?>
<script>
  function openEdit(id,nombre,apellido,email,contraseña){ 
    document.getElementById('edit_id').value = id; 
    document.getElementById('edit_nombre').value = nombre; 
    document.getElementById('edit_apellido').value = apellido; 
    document.getElementById('edit_email').value = email; 
    document.getElementById('edit_contraseña').value = contraseña;     
    var modal = new bootstrap.Modal(document.getElementById('modalEdit')); 
    modal.show(); 
    } 
    $(document).ready(function(){ $('#tbl').DataTable(); });
</script>