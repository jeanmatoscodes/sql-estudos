-- PRÁTICA SQL - AGREGAÇÕES
-- Uso de DISTINCT, COUNT, SUM e AVG com filtros


-- Consulta 01
-- Identifica as diferentes categorias existentes

SELECT DISTINCT categoria
FROM produtos;


-- Consulta 02
-- Conta a quantidade total de produtos

SELECT COUNT(*)
FROM produtos;


-- Consulta 03
-- Conta a quantidade de produtos da categoria Eletrônicos

SELECT COUNT(*)
FROM produtos
WHERE categoria = 'Eletrônicos';


-- Consulta 04
-- Soma o estoque total de produtos

SELECT SUM(estoque)
FROM produtos;


-- Consulta 05
-- Soma o estoque dos produtos da categoria Eletrônicos

SELECT SUM(estoque)
FROM produtos
WHERE categoria = 'Eletrônicos';


-- Consulta 06
-- Soma o estoque da categoria Livros

SELECT SUM(estoque)
FROM produtos
WHERE categoria = 'Livros';


-- Consulta 07
-- Soma o estoque da categoria Casa para produtos com preço abaixo de 500

SELECT SUM(estoque)
FROM produtos
WHERE categoria = 'Casa'
AND preco < 500;


-- Consulta 08
-- Calcula a média de preço de todos os produtos

SELECT AVG(preco)
FROM produtos;


-- Consulta 09
-- Calcula a média de preço dos produtos da categoria Eletrônicos

SELECT AVG(preco)
FROM produtos
WHERE categoria = 'Eletrônicos';


-- Consulta 10
-- Calcula a média de preço dos produtos da categoria Casa com preço acima de 300

SELECT AVG(preco)
FROM produtos
WHERE categoria = 'Casa'
AND preco > 300;


-- Consulta 11
-- Conta os produtos da categoria Livros com preço entre 100 e 500

SELECT COUNT(*)
FROM produtos
WHERE categoria = 'Livros'
AND preco BETWEEN 100 AND 500;


-- Consulta 12
-- Calcula a média de preço da categoria Alimentos para produtos com estoque abaixo de 50

SELECT AVG(preco)
FROM produtos
WHERE categoria = 'Alimentos'
AND estoque < 50;


-- Consulta 13
-- Conta produtos da categoria Jardim com estoque acima de 40 e preço abaixo de 600

SELECT COUNT(*)
FROM produtos
WHERE categoria = 'Jardim'
AND estoque > 40
AND preco < 600;