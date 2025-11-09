SportEasy - Código PHP (modo clásico) - Conexión a DB 'equipos_app'
Instrucciones:
1. Copia la carpeta 'sporteasy' a C:\xampp\htdocs\sporteasy
2. Asegúrate de tener la base de datos 'equipos_app' importada en phpMyAdmin
3. Configuración de conexión en db/connection.php (host, puerto, dbname, user, pass)
   - Actualmente está configurado a: host=127.0.0.1, port=3306, dbname=equipos_app, user=root, pass=''
4. Inicia Apache y MySQL en XAMPP
5. Abre http://localhost/sporteasy/login.php y usa credenciales: admin/123 (u otros)
6. CRUDs incluidos: admin, entrenador, jugador, directivo, equipo
7. Vistas de consulta: notificacion, reto, servicio, factura, dispositivo, monitoreo, entrenamiento
Notas de seguridad:
- Este proyecto es para pruebas. Para producción hashea contraseñas y aplica control de acceso por rol más estricto.
