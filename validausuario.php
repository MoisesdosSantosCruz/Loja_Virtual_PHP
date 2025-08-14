<?php
include 'conexao.php';

session_start(); //Criando uma sessão

$Vemail = $_POST['txtemail']; //Email 
$Vsenha = $_POST['txtsenha']; //Senha

//echo $Vemail.'<br>';
//echo $Vsenha.'<br>';

$consulta = $cn->query("select cd_usuario,nm_usuario,ds_email,ds_senha,ds_status from tbUsuario where ds_email = '$Vemail' and ds_senha = '$Vsenha'");

if($consulta->rowCount() == 1){ //echo 'usuario ESTÁ cadastrado'; Caso exista as linhas.
    $exibeUsuario = $consulta->fetch(PDO::FETCH_ASSOC);

    if($exibeUsuario['ds_status'] == 0){ //Usuário comum
        $_SESSION['ID'] = $exibeUsuario['cd_usuario'];
        $_SESSION['Status'] = 0;
        header('location: index.php');
    
    }
    else{
    $_SESSION['ID'] = $exibeUsuario['cd_usuario']; 
    $_SESSION['Status'] = 1; //Administrador
        header('location: index.php');
            
    }
}
else{
    header('location: error.php');

}
?>