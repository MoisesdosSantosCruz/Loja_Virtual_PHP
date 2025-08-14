<!doctype html>
<html lang="pt-br">
<head>
  <title>Loja Virtual - Temática Sonic</title>
  <meta charset="UTF-8"/>
  <meta name="viewport" content="width=device-width,initial-scale=1"/>
  <link rel="shortcut icon" href="img/sonic.png"/>
  <link rel="stylesheet" href="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/css/bootstrap.min.css"/>
  <script src="https://ajax.googleapis.com/ajax/libs/jquery/3.2.1/jquery.min.js"></script>
  <script src="https://maxcdn.bootstrapcdn.com/bootstrap/3.3.7/js/bootstrap.min.js"></script>
    

 
  
  <style type="text/css">
  .navbar{margin-bottom: 0; }
  </style>
</head>

<body><!-- PHP acessando o banco de dados, consulta --> 
  <?php
    session_start();
    include 'nav.php';
    include 'cabecalho.html';
    include 'conexao.php';

    $cat = $_GET ['cat'];
    $consulta = $cn->query("select cd_Game, nm_Game, vl_preco,ds_Capa, qt_estoque from vw_Game where ds_categoria = '$cat'");

  ?>
 
  <div class="container-fluid">
    <div class="row">
      <?php while($exibe = $consulta->fetch(PDO::FETCH_ASSOC)){ ?>
      
        <div class="col-sm-3">
        <img src="img/<?php echo $exibe['ds_Capa'];?>" class="img-responsive" style="height:350px; width: 600px;">
        <div><h4><b><?php echo mb_strimwidth($exibe['nm_Game'],0,25,'...'); ?></b></h4></div>
        <div><h5><?php echo number_format($exibe ['vl_preco'],2,',','.'); ?></h5></div>
        
        <div class="text-center">
          <a href="detalhes.php?cd=<?php echo $exibe['cd_Game'];?>">
            <button class="btn btn-lg btn-block btn-info">
            <span class="glyphicon glyphicon-info-sign"> Detalhes</span>
            </button>
          </a>
        </div>

        <div class="text-center" style= "margin-top:5px; margin-bottom=5px;">
          <?php if($exibe['qt_estoque'] > 0) { ?>


          <button class="btn btn-lg btn-block btn-success" >
            <span class="glyphicon glyphicon-usd"> Comprar</span>
          </button>
        
        
          <?php } else { ?> 
            
            <button class="btn btn-lg btn-block btn-danger" disabled>
            <span class="glyphicon glyphicon-remove-circle"> Indisponível</span>
            </button>
          
            <?php }?>
        
        </div>
        
        <br>

      </div>
      
      <?php } ?>
      
    </div>
  </div>
  <br><br><br>
 
 <?php include 'rodape.html';
 ?>


</body>
</html>