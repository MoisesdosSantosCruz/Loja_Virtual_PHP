<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mostrar Produtos</title>
</head>
<body>

    <?php
        //Conexão com o Banco para gerar uma consulta
      include 'conexao.php';
      $consulta = $cn->query('select * from vw_Game');
      while($exibe = $consulta->fetch(PDO::FETCH_ASSOC)){


        //Exibir os dados atráves da variável $exibe
      echo $exibe['nm_Game'].'<br>';
      echo $exibe['vl_preco'].'<br>';
      echo $exibe['ds_Categoria'].'<br>';
      echo $exibe['nm_Empresa'].'<br>'; 
      echo $exibe['ds_Capa'].'<br>';
      echo $exibe['qt_estoque'].'<br>';
      echo $exibe['ds_Resumo_Jogo'].'<br>';
      echo $exibe['sg_lancamento'].'<br>';
      echo '<hr>';
        }
    ?>

</body>
</html>