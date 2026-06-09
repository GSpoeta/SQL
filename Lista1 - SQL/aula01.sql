create database aula_de_hoje;


use aula_de_hoje;

create table aluno(
nome varchar(50), 
idade int(3), -- 
sexo char(1),
peso float,
altura double,
nacionalidade varchar(20)
);

desc aluno;

drop table aluno; 			-- apagar tabela
drop database aula_de_hoje; -- apagar banco de dados


-- ----

create database mdc_aula_de_hoje 
default character set utf8mb4		 -- constrait (regra) para caracteres especiais
default collate utf8mb4_general_ci;	 -- para acentuação

-- caso esquecermos de add as constrait


create table alunos(
id int not null auto_increment,
nome varchar(50) not null,
nascimento date,
sexo enum('M','F','O'),
peso decimal(5,2), -- 000,00  102,30
altura decimal(3,2), -- 1,75
nacionalidade varchar(50) default 'Brasil',
primary key (id)
)default charset = utf8mb4;

desc alunos;

select * from alunos; -- consultando a tabela

-- maneira padrão
insert into alunos (id, nome, nascimento, sexo, peso, altura, nacionalidade)
values (default,'Bryan', '2007-06-10','M', '52.10', '1.70',default);

-- maneira simplificada / dinâmica
insert into alunos 
values (id, nome, nascimento, sexo, peso, altura, nacionalidade),
(default,'Bernardo', '2007-06-10','M', '52.10', '1.70',true),
(default,'Bryan', '2007-06-10','M', '52.10', '1.70',false),
(default,'Bryan', '2007-06-10','M', '52.10', '1.70',default),
(default,'Bryan', '2007-06-10','M', '52.10', '1.70',default),
(default,'Bryan', '2007-06-10','M', '52.10', '1.70',default),
(default,'Bryan', '2007-06-10','M', '52.10', '1.70',default);






















