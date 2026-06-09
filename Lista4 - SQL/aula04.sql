-- aula 4 - select

select * from antiquario;

-- ORDER BY - ordena números, letra (ordem alfabética), datas, etc.
select * from antiquario
order by id desc;

-- WHERE - Condição
select * from antiquario
where ano > 1905 and ano < 1980;

-- Selecionando por coluna
select ano, categoria from antiquario
where ano > 1905 and ano < 1980;

-- BETWEEN - Selecionar intervalos / entre valores
select * from antiquario
where ano between 1901 and 1910;

-- IN 
select * from antiquario
where ano in (1905,1980);

-- LIKE
select * from antiquario
where categoria like '%e';

-- WILDCARD - o '_' ocupa 1 caracter
select * from usuarios
where nome like '_______'; -- 7

-- DISTINCT - distinguir sem repetir
select distinct cidade from usuarios;

-- FUNÇÕES DE AGREGAÇÃO
-- COUNT, MAX, SUM, MIN, AVG

select * from alunos;

select count(*) from alunos; -- conta as linhas
select max(peso) from alunos; -- mostra o valor máximo de uma determinada coluna
select sum(peso) from alunos; -- somar valores de um campo numérico
select min(nascimento) from alunos; -- mostra o valor mínimo de uma determinada coluna
select avg(peso) from alunos; -- determina a média dos valores ""


-- Criar tabela
CREATE TABLE vendas (
    id INT AUTO_INCREMENT PRIMARY KEY,
    produto VARCHAR(100) NOT NULL,
    quantidade INT NOT NULL,
    preco_unidade DECIMAL(10,2) NOT NULL
);

-- Inserir registros
INSERT INTO vendas (produto, quantidade, preco_unidade) VALUES
('Notebook', 3, 3500.00),
('Notebook', 4, 3500.00),
('Monitor', 2, 900.00),
('Monitor', 5, 900.00),
('Teclado', 10, 45.00),
('Mouse', 8, 30.00),
('Impressora', 6, 750.00);

-- GROUP BY - faz agrupamento de colunas
SELECT produto, sum(quantidade) AS total_vendido
FROM vendas GROUP BY produto;

select nacionalidade, count(*) as total_alunos
from alunos group by nacionalidade;

-- GROUP BY com HAVING - faz agrupamento de colunas filtrando resultado do group by

-- alunos com o peso menor que 60kg
select nome, min(peso) from alunos
group by nome having min(peso_kg) < 60;


-- apenas produtos com total_vendas superior que 5 unidade 
SELECT produto, sum(quantidade) AS total_vendido
FROM vendas GROUP BY produto having sum(quantidade) > 5;

-- produtos que custaram mais de 50 reais e tiveram um total_vendas
-- acima de 5 unidade
select produto, sum(quantidade) as total_vendido
from vendas where preco_unidade > 50 group by produto
having sum(quantidade) > 5;






