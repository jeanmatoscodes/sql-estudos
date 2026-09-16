-- PRÁTICA SQL - INNER JOIN
-- Relacionamento entre tabelas
-- Evolução do uso de nomes completos para aliases


-- Consulta 01
-- Primeiro INNER JOIN utilizando os nomes completos das tabelas

SELECT *
FROM vendas
INNER JOIN produtos
ON vendas.produto_id = produtos.id
LIMIT 5;


-- Consulta 02
-- INNER JOIN com seleção de colunas específicas

SELECT vendas.id, produtos.nome, produtos.categoria, vendas.valor_total
FROM vendas
INNER JOIN produtos
ON vendas.produto_id = produtos.id
LIMIT 5;


-- Consulta 03
-- INNER JOIN utilizando aliases
-- vendas = v
-- produtos = p

SELECT *
FROM vendas v
INNER JOIN produtos p
ON v.produto_id = p.id
LIMIT 5;


-- Consulta 04
-- INNER JOIN com aliases e filtro por categoria

SELECT *
FROM vendas v
INNER JOIN produtos p
ON v.produto_id = p.id
WHERE p.categoria = 'Livros';


-- Consulta 05
-- INNER JOIN com aliases e filtro por valor

SELECT *
FROM vendas v
INNER JOIN produtos p
ON v.produto_id = p.id
WHERE v.valor_total > 500;


-- Consulta 06
-- INNER JOIN entre três tabelas utilizando nomes completos

SELECT *
FROM vendas
INNER JOIN produtos
ON vendas.produto_id = produtos.id
INNER JOIN usuarios
ON vendas.usuario_id = usuarios.id
LIMIT 5;


-- Consulta 07
-- INNER JOIN entre três tabelas utilizando aliases
-- vendas = v
-- produtos = p
-- usuarios = u

SELECT *
FROM vendas v
INNER JOIN produtos p
ON v.produto_id = p.id
INNER JOIN usuarios u
ON v.usuario_id = u.id
LIMIT 5;


-- Consulta 08
-- INNER JOIN entre três tabelas com filtro por estado

SELECT *
FROM vendas v
INNER JOIN produtos p
ON v.produto_id = p.id
INNER JOIN usuarios u
ON v.usuario_id = u.id
WHERE u.estado IN ('RJ', 'SP');


-- Consulta 09
-- INNER JOIN entre três tabelas com filtro por valor da venda

SELECT *
FROM vendas v
INNER JOIN produtos p
ON v.produto_id = p.id
INNER JOIN usuarios u
ON v.usuario_id = u.id
WHERE v.valor_total > 1000;