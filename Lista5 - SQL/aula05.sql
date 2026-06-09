-- aula 05

create database mdc_locadora
default character set utf8mb4		 
default collate utf8mb4_general_ci;

create table filmes(
idfilme int not null auto_increment primary key,
nome varchar(100) not null,
ano year
) default charset utf8mb4;

create table usuarios(
id_usuario int not null auto_increment primary key,
nome varchar(50) not null,
filme_preferido int,
foreign key(filme_preferido) references filmes(idfilme)
)default charset utf8mb4;

drop table usuarios;

insert into usuarios (nome) values ('Bryan'),('Bernardo'),('Willy');

select * from usuarios;

insert into filmes (nome,ano) values
('O Senhor dos Anéis',2001),
('Matrix',1999),
('A Origem',2010);

select * from filmes;



-- Atualizando um filme_preferido a um usuário
update usuarios set filme_preferido = '3' where id_usuario = '1';

-- Tentando excluir um filme referenciado
delete from filmes where idfilme = '2';

delete from filmes where idfilme = 1;

-- Anulando o filme_preferido do usuario 2
update usuarios set filme_preferido = null
where filme_preferido = 3;

delete from filmes where idfilme = 2;

-- INNER JOIN - Combinar tabelas
select u.nome `Nome do Usuário`, f.nome `Nome do Filme`, f.ano 
from usuarios as u inner join filmes as f  
on f.idfilme = u.filme_preferido;

-- LEFT JOIN - Inclui todos os usuários
select u.nome, u.filme_preferido, f.nome, f.ano
from usuarios as u left outer join filmes as f
on f.idfilme = u.filme_preferido;

-- RIGHT JOIN - Inclui todos os filmes
select u.nome, u.filme_preferido, f.nome, f.ano
from usuarios as u right outer join filmes as f
on f.idfilme = u.filme_preferido;

create table usuario_assiste_filme(
id int not null auto_increment primary key,
dia date,
idusuario int,
idfilme int,
foreign key (idusuario) references usuarios(id_usuario),
foreign key (idfilme) references filmes (idfilme)
)default charset = utf8mb4;

truncate table filmes;

desc filmes;
select * from filmes;
select * from usuarios;
desc usuarios;

insert into usuario_assiste_filme values
(default,'2014-03-01','1','3'),
(default,'2025-05-10','1','4'),
(default,'2022-04-05','2','4'),
(default,'2024-01-09','3','3'),
(default,'2020-10-10','3','4');

select * from usuario_assiste_filme;

-- 	Combinando 3 tabelas
select u.nome `Nome do Usuário`,f.nome `Nome do Filme`
from usuarios as u join usuario_assiste_filme as uaf
on u.id_usuario = uaf.idusuario
join filmes as f
on f.idfilme = uaf.idfilme;






