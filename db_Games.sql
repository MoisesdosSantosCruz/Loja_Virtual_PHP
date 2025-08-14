create database db_Games;
use db_Games;

-- drop database db_Games;

create table tbEmpresa(
cd_Empresa int primary key auto_increment,
nm_Empresa varchar(45) not null
);


create table tbCategoria(
cd_Categoria int primary key auto_increment,
ds_Categoria varchar(25) not null
); 


create table tbGame(
cd_Game int primary key auto_increment,
nm_Game varchar(70) not null,
vl_preco decimal(6,2) not null,
cd_Categoria int not null,
cd_Empresa int not null,
ds_Capa varchar(255) not null, 
qt_estoque int not null,
ds_Resumo_Jogo text not null,
sg_lancamento enum('S','N') not null
);
alter table tbGame add constraint fk_Cat foreign key(cd_Categoria) references tbCategoria(cd_Categoria);
alter table tbGame add constraint fk_Empresa foreign key(cd_Empresa) references tbEmpresa(cd_Empresa);

insert into tbEmpresa 
values(default, 'Sega'); -- Colocar os autores futuramente.

select * from tbGame;
select * from tbEmpresa; 
 
 insert into tbCategoria
 values(default, 'Ação'),
 (default, 'Corrida'),
 (default, 'Aventura'),
 (default, 'Especiais');

 
 select * from tbCategoria;

-- inserção dos jogos.
insert into tbGame
values(default, 'Sonic Generations', 99.50, 1, 1, 'SonicGenerations','10','<p> Este jogo é onde Sonic e seus amigos ficam presos no espaço-tempo entre o passado e o presente. </p>', 'N'),
(default,'Sonic Unleashed', 59.00, 1, 1, 'sonicunleashed','10', '<p> Se passa onde Sonic é capturado pelo Doutor Eggman onde utiliza uma das suas ideias para destruir o mundo, porém isso acaba fazendo o Sonic torna-se em "Ouriço-Lobo" à noite</p>','N'),
(default, 'Sonic & All-Stars Racing Transformed', 99.50, 2, 1,'SonicTransformed','10','<p> Jogo de corrida onde você pode transformar aos carros na medida do percurso da corrida</p>','N'),
(default, 'Sonic R', 42.86, 2, 1, 'Sonicr','10', '<p> Jogo de corrida onde você pode controlar vários pesonagens diferentes</p>', 'N'),
(default, 'Sonic Adventure', 42.90, 3, 1, 'SonicAdventure','10','<p> Um ancião terrível, libertado pelo Eggman, traz caos a cidade</p>','N'),
(default, 'Sonic Adventure 2', 53.90, 3,1,'SonicAdventure2','10','<p> Sonic se encontra com o seu mais novo rival</p>','S'),
(default, 'Sonic Frontiers', 249.00, 4, 1,'sonicfrontiers','10','<p> Você se perdeu num mundo desconhecido e deverá salvar seus amigos do mal que se esconde</p>','S'),
(default, 'Sonic Mania', 99.50, 4, 1,'SonicMania','10','<p> Aventuras com Sonic, Tails e Knuckles em 2d!</p>','N'),
(default, 'Sonic Colors: Ultimate', 199.50, 1,1,'SonicColors','10','<p> Venha se tivertir com aventuras num parque inter-estrelar!</p>','N'),  
(default, 'Sonic Forces',179.50, 1, 1,'sonicforces','10','<p> O mundo está em suas mãos, junte-se a resistencia!','N'),
(default, 'Sonic Superstars', 0, 4, 1,'SonicSuperstars','0','<p> Lançamento onde terás 4 personagens: Sonic, Tails Knuckles e Amy</p>','S'),
(default,'Sonic lost World', 149.50, 3, 1,'SonicLostWorld','10','<p> Você escontrou um planeta, um mundo de ilhas, explore-as e encontre com mais adversários</p>','N'), 
(default, 'Sonic Origins', 158.00, 3, 1,'SonicOrigins','10','<p> Volte às origens </p>', 'S'),
(default,'The Murder of Sonic the Hedgehog', 0, 4, 1,'MurderOfsonic','0','<p> Você descobrirá o mistério por trás do assassinato? </p>','N'),
(default, 'Sonic 3D Blast', 0, 4, 1,'Sonic3DBlast','0', '<p> Jogo de aventura</p>','N');

select * from tbGame;

create view vw_Game -- Uma view é como se fosse um espelho de uma tabela.
as select 
	tbGame.cd_Game,
	tbGame.nm_Game,
    tbGame.vl_preco,
    tbCategoria.ds_Categoria,
    tbEmpresa.nm_Empresa,
    tbGame.ds_Capa,
    tbGame.qt_estoque,
    tbGame.ds_Resumo_Jogo,
    tbGame.sg_lancamento
from tbGame inner join tbEmpresa
	on tbGame.cd_Empresa = tbEmpresa.cd_Empresa
    inner join tbCategoria
    on tbGame.cd_Categoria = tbCategoria.cd_Categoria;
    
    select * from vw_Game;
	select nm_Game, vl_preco, ds_Capa from vw_Game;
    
    select nm_Game, vl_preco,ds_Capa from vw_Game where sg_lancamento = 'S';
        select nm_Game, vl_preco,ds_Capa from vw_Game where ds_categoria = 'Aventura';
        
        
create table tbUsuario(
cd_usuario int primary key auto_increment,
nm_usuario varchar(80) not null,
ds_email varchar(80) not null,
ds_senha varchar(6) not null,
ds_status boolean not null,
ds_endereco varchar(80) not null,
ds_cidade varchar(30) not null,
no_cep char(9) not null
);

insert into tbUsuario
values(default, 'Orlindo Omiya', 'Orlindo@gmail.com', '123456', 1, 'Rua Adamastor, 58', 'Santos', '85252-020');
insert into tbUsuario
values(default, 'Janailson Matias', 'Matias@gmail.com', '654321', 0, 'Rua jaraguá, 128', 'São Paulo','08881-040');
insert into tbUsuario
values(default, 'Olidio Junior', 'Olidio@hot.com', '321456', 0, 'Rua Ponpeia, 400', 'São Paulo','06585-040');


select * from tbGame where nm_game like '%Unleashed';

-- Update para colocar a extenção aos nomes das imagens
Delimiter $$
create procedure spAtualizarGame(vcd_Game int, vds_Capa varchar(255))
begin
if exists(select cd_Game from tbGame where cd_Game = vcd_Game) then
update tbGame
set 
ds_Capa = vds_Capa
where cd_Game = vcd_Game;
end if;
end $$


call spAtualizarGame(1, 'SonicGenerations.jpeg');
call spAtualizarGame(2,'sonicunleashed.jpeg');
call spAtualizarGame(3,'SonicTransformed.jpeg');
call spAtualizarGame(4,'Sonicr.jpeg');
call spAtualizarGame(5,'SonicAdventure.jpeg');
call spAtualizarGame(6,'SonicAdventure2.jpeg');
call spAtualizarGame(7,'sonicfrontiers.jpeg');
call spAtualizarGame(8,'SonicMania.jpeg');
call spAtualizarGame(9,'SonicColors.jpeg');
call spAtualizarGame(10,'sonicforces.jpeg');
call spAtualizarGame(11,'SonicSuperstars.jpeg');
call spAtualizarGame(12,'SonicLostWorld.jpeg');
call spAtualizarGame(13,'SonicOrigins.jpeg');
call spAtualizarGame(14,'MurderOfsonic.jpeg');
call spAtualizarGame(15,'Sonic3DBlast.jpeg');

delete from tbGame where cd_Game = 17;
select * from tbGame;

