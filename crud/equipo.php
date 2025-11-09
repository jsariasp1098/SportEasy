<?php
require_once __DIR__ . '/../includes/auth.php';
require_once __DIR__ . '/../db/connection.php';
include_once __DIR__ . '/../includes/header.php';
$action = $_POST['action'] ?? ''; $msg='';
if ($_SERVER['REQUEST_METHOD']==='POST') {
  if ($action==='add') {
    $stmt = $pdo->prepare('INSERT INTO equipo (nombre, idDeporte, idCategoria) VALUES (?, ?, ?)');
    $stmt->execute([
      $_POST['nombreEquipo'],
      $_POST['idDeporte'],
      $_POST['idCategoria']]); 
    $msg='Equipo agregado';
  } elseif ($action==='edit') {
    $id=(int)$_POST['idEquipo']; 
    $stmt=$pdo->prepare('UPDATE equipo SET nombre=?, idDeporte=?, idCategoria=? WHERE idEquipo=?'); 
    $stmt->execute([$_POST['nombre'],$_POST['idDeporte'],$_POST['idDeporte'],$id]); 
    $msg='Equipo actualizado';
  } elseif ($action==='delete') { 
    $id=(int)$_POST['id']; 
    $pdo->prepare('DELETE FROM equipo WHERE idEquipo=?')->execute([$id]); 
    $msg='Equipo eliminado'; 
  }
}
$rows = $pdo->query('
    SELECT 
        e.idEquipo,
        e.nombre AS nombreEquipo,
        e.idDeporte,
        e.idCategoria,
        d.nombre AS nombreDeporte,
        c.nombreCategoria
    FROM equipo e
    JOIN deporte d ON e.idDeporte = d.idDeporte
    JOIN categoria c ON e.idCategoria = c.idCategoria
')->fetchAll();
?>
<div class="row">
  <div class="col-12">
    <h3 class="text-white">Equipos</h3>
    <?php if($msg){ ?>
      <div class="alert alert-info"><?=htmlspecialchars($msg)?>
      </div><?php } ?>
    <button class="btn btn-success mb-2" data-bs-toggle="modal" data-bs-target="#modalAdd">Agregar Equipo</button>
    <table id="tbl" class="display" style="width:100%">
      <thead>
        <tr>
          <th>ID</th>
          <th>Nombre Equipo</th>
          <th>Deporte</th>
          <th>Categoria</th>
          <th>Accion</th>
        </tr>
      </thead>
      <tbody>
        <?php foreach($rows as $r){ 
          ?><tr>
            <td><?=htmlspecialchars($r['idEquipo'])?></td>
            <td><?=htmlspecialchars($r['nombreEquipo'])?></td>
            <td><?=htmlspecialchars($r['nombreDeporte'])?></td>
            <td><?=htmlspecialchars($r['nombreCategoria'])?></td>
            <td><button class="btn btn-sm btn-primary" 
                    onclick="openEdit(
                        <?= $r['idEquipo'] ?>,
                        '<?= addslashes($r['nombreEquipo']) ?>',
                        '<?= addslashes($r['idDeporte']) ?>',
                        '<?= addslashes($r['idCategoria']) ?>'                   
                    )">Editar</button>
            <form style="display:inline" method="post" onsubmit="return confirm('Eliminar?');">
              <input type="hidden" name="id" value="<?= $r['idEquipo'] ?>">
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
        <?php
            $deportes = $pdo->query("SELECT idDeporte, nombre FROM deporte")->fetchAll();
            $categorias = $pdo->query("SELECT idCategoria, nombreCategoria FROM categoria")->fetchAll();
        ?>
      <form method="post" class="modal-content">
        <input type="hidden" name="action" value="add">
        <div class="modal-header"><h5 class="modal-title">Agregar Equipo</h5><button type="button" class="btn-close" data-bs-dismiss="modal"></button></div>
            <div class="modal-body">
                <div class="mb-3">
                <label class="form-label">Nombre Equipo</label>
                <input class="form-control" name="nombreEquipo" required>
                </div>
                <div class="mb-3">
                <label class="form-label">Deporte</label>
                <select class="form-select" name="idDeporte" required>
                    <option value="">Seleccione un deporte</option>
                    <?php foreach ($deportes as $dep): ?>
                    <option value="<?= htmlspecialchars($dep['idDeporte']) ?>">
                                    <?= htmlspecialchars($dep['nombre']) ?>
                    </option>
                    <?php endforeach; ?>
                </select>
                </div>
                <div class="mb-3">
                <label class="form-label">Categoria</label>
                <select class="form-select" name="idCategoria" required>
                    <option value="">Seleccione una categoría</option>
                    <?php foreach ($categorias as $cat): ?>
                    <option value="<?= htmlspecialchars($cat['idCategoria']) ?>">
                                    <?= htmlspecialchars($cat['nombreCategoria']) ?>
                    </option>
                    <?php endforeach; ?>
                </select>
                </div>
        <div class="modal-footer">
          <button class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
          <button class="btn btn-primary">Guardar</button>
        </div>
    </form>
  </div>
</div>
</div>
</div>

<div class="modal fade" id="modalEdit" tabindex="-1">
  <div class="modal-dialog">
    <?php
            $deportes = $pdo->query("SELECT idDeporte, nombre FROM deporte")->fetchAll();
            $categorias = $pdo->query("SELECT idCategoria, nombreCategoria FROM categoria")->fetchAll();
    ?>
    <form method="post" class="modal-content">
      <input type="hidden" name="action" value="edit">
      <input type="hidden" name="idEquipo" id="edit_id">
      <div class="modal-header">
        <h5 class="modal-title">Editar Equipo</h5>
        <button type="button" class="btn-close" data-bs-dismiss="modal"></button>
      </div>
      <div class="modal-body">
        <div class="mb-3">
          <label class="form-label">Nombre Equipo</label>
          <input class="form-control" name="nombre" id="edit_nombre" required>
        </div>
        <div class="mb-3">
        <label class="form-label">Deporte</label>
        <select class="form-select" name="idDeporte" id="edit_idDeporte" required>
            <option value="">Seleccione un deporte</option>
            <?php foreach ($deportes as $dep): ?>
            <option value="<?= htmlspecialchars($dep['idDeporte']) ?>">
                            <?= htmlspecialchars($dep['nombre']) ?>
            </option>
            <?php endforeach; ?>
        </select>
        </div>
        <div class="mb-3">
        <label class="form-label">Categoria</label>
        <select class="form-select" name="idCategoria" id="edit_idCategoria" required>
            <option value="">Seleccione una categoría</option>
            <?php foreach ($categorias as $cat): ?>
            <option value="<?= htmlspecialchars($cat['idCategoria']) ?>">
                            <?= htmlspecialchars($cat['nombreCategoria']) ?>
            </option>
            <?php endforeach; ?>
        </select>
        </div>
      <div class="modal-footer">
        <button class="btn btn-secondary" data-bs-dismiss="modal">Cancelar</button>
        <button class="btn btn-primary">Guardar</button>
      </div>
    </form>
  </div>
</div>
</div>

<?php include_once __DIR__ . '/../includes/footer.php'; ?>
<script>
  function openEdit(idEquipo,nombre,idDeporte,idCategoria){ 
    document.getElementById('edit_id').value = idEquipo; 
    document.getElementById('edit_nombre').value = nombre; 
    document.getElementById('edit_idDeporte').value = idDeporte; 
    document.getElementById('edit_idCategoria').value = idCategoria;    
    var modal = new bootstrap.Modal(document.getElementById('modalEdit')); 
    modal.show(); 
    } 
    $(document).ready(function(){ $('#tbl').DataTable(); });
</script>