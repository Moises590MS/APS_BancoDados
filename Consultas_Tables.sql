-- Consulta simples utilizando SELECT
select * from Produtos;
select * from Cliente;
select * from Categoria;
select * from itens_locacao;
select * from locacao;

-- Consulta utilizando WHERE 
SELECT * FROM Produtos
WHERE preco > 140;

-- Consulta utilizando ORDER BY para ordenar os produtos pelo maior preço
SELECT * FROM produtos
ORDER BY preco DESC;

-- Consulta utilizando AVG para calcular a média de preços dos produtos
SELECT AVG(preco) AS media_preco
FROM Produtos;


-- Consulta utilizando JOIN para relacionar produtos e categorias, Relacionamento 1:N entre categorias e produtos
SELECT P.nome, C.nome_categoria
FROM produtos P
JOIN categoria C
ON P.id_categoria = C.id_categoria;

-- Consulta utilizando JOIN para relacionar clientes e locacoes, Relacionamento 1:N entre clientes e locacoes
SELECT C.nome, l.data_locacao
FROM cliente C
JOIN locacao l
ON C.id_cliente = l.id_cliente;

-- Consulta utilizando múltiplos JOINs entre clientes, locacoes, itens_locacao e produtos, Relacionamento N:N
SELECT C.nome, P.nome
FROM cliente C
JOIN locacao l
ON C.id_cliente = l.id_cliente
JOIN itens_locacao i
ON l.id_locacao = i.id_locacao
JOIN produtos P
ON i.id_produtos = P.id_produtos;


-- Consulta utilizando função de agregação COUNT para contar os produtos cadastrados
SELECT COUNT(*) AS total_produtos
FROM Produtos;


-- Consulta utilizando GROUP BY para agrupar locacoes por cliente
SELECT id_cliente, COUNT(*)
FROM locacao
GROUP BY id_cliente;


-- Consulta utilizando HAVING para filtrar clientes com mais de uma locação
SELECT id_cliente, COUNT(*)
FROM locacao
GROUP BY id_cliente
HAVING COUNT(*) > 1;


-- Consulta utilizando subconsulta para localizar clientes que possuem locações cadastradas
SELECT nome
FROM Cliente
WHERE id_cliente IN (
SELECT id_cliente
FROM locacao
);

-- Consulta otimizada selecionando apenas as colunas necessárias da consulta
SELECT P.nome, P.preco, C.nome_categoria
FROM produtos P
JOIN categoria C
ON P.id_categoria = C.id_categoria;