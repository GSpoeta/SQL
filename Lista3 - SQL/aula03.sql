-- aula 3 - manipulação de linhas
-- update - delete - truncate

create database mdc_megabazar 
default character set utf8mb4		 
default collate utf8mb4_general_ci;

create table antiquario(
id int not null primary key auto_increment,
categoria varchar(30),
tipo varchar(30),
quantidade int,
ano year
) default charset = utf8mb4;

insert into antiquario values
(default, 'Múzica','Dico de Viniu','40','1960'),
(default, 'Espelios','Vidro','20','1980'),
(default, 'Vidio Gaime','Fita','10','1910'),
(default,'Chicara','Argila','40','1901'),
(default,'Bebida','Vodika','10','1905');

select * from antiquario;

-- update: modificar dados existentes
-- permite alterar valores específicos, atualizando os dados

update antiquario
set categoria = 'Espelhos'
where id = 2;

-- deletando quantidade de itens com 40 unidades (limitando a 1)
delete from antiquario
where quantidade = 40
limit 1;

-- limpa toda a lista, mantendo a tabela
truncate table antiquario; 


--  Backups     x     Save Scripts
-- Guarda tudo     Salva o que tem no ecrã



