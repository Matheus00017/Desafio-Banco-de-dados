create table produtos
(
 id_produto int primary key NOT NULL,
 nome varchar(200) NOT NULL,
 valor_custo decimal(10,2) NOT NULL,
 preco_venda decimal (10,2) NOT NULL
);

--1º Exercicio - adicionando produtos
INSERT INTO produtos (id_produto, nome, valor_custo, preco_venda)
values (1, 'Smartphone', 200.00, 400.00);

INSERT INTO produtos (id_produto, nome, valor_custo, preco_venda)
values (2, 'Café', 5.00, 10.00);

--2º Exercicio Autalizando o preço de um produto

UPDATE produtos
set preco_venda = 15.00
where nome = 'Café';

--Testado os produtos foram criados

SELECT * FROM produtos;

--3º Exercicio -Retornou os 2 produtos ordenado por preço

SELECT TOP 5 nome, preco_venda
FROM produtos
ORDER BY preco_venda DESC;

-- 4º Exercicio - DELET - Nenhum produto foi deletado pois os dois tem o proco_vendas maior que o valor_custo
DELETE FROM produtos
WHERE preco_venda < valor_custo;

-- testado os produtos não foram deletados
SELECT * FROM produtos;