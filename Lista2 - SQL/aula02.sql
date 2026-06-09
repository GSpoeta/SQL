-- aula 2 - modificando colunas //////////////////////////////////

-- add column: adicionando uma nova coluna na tabela (com after)
alter table alunos 
add column cpf char(11) after id;

-- modify column: altera o tipo de dado e/ou restrições
alter table alunos 
modify column nome varchar(200) not null;

-- change column: renomeia uma coluna e permite alterar tipo de dado/restrição
alter table alunos
change column peso peso_kg decimal(5,2); 

-- rename to: altera o nome da tabela
alter table tabela_alunos
rename to alunos;

-- 



