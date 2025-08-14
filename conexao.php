<!-- Conexão com o banco de dados -->
<?php

$servidor = "localhost";
$usuario =   "root";
$senha = "07@182006mo";
$banco = "db_Games";

//CN = conexão.
$cn = new PDO("mysql:host=$servidor;dbname=$banco", $usuario, $senha);

?>