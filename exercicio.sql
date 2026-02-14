CREATE TABLE TBPRODUTO(
	CDPRODUTO INT PRIMARY KEY,
	NOME VARCHAR(100),
	PRECO DECIMAL(9,2),
	PESO DECIMAL(10,2)
);

INSERT INTO TBPRODUTO VALUES
	(1, 'Notebook Dell Inspiron', 3500.00, 2.50),
	(2, 'Mouse Óptico USB', 45.90, 0.15),
	(3, 'Teclado Mecânico', 299.99, 0.80),
	(4, 'Monitor 24 Polegadas', 899.90, 3.20),
	(5, 'HD Externo 1TB', 379.50, 0.25);

INSERT INTO TBPRODUTO(CDPRODUTO, NOME, PRECO, PESO)
VALUES(6, 'Produto Pesado', 50, 11);

CREATE TABLE TBCLIENTE(
	ID_CLIENTE INT PRIMARY KEY,
	NOME VARCHAR(100),
	CIDADE VARCHAR(100)
);

INSERT INTO TBCLIENTE(ID_CLIENTE, NOME, CIDADE)
VALUES
	(1, 'Anderson S.', 'São Paulo'),
	(2, 'nome Legal', 'Brasília'),
	(3, 'Eduardo', 'Joinville'),
	(4, 'Carlos', 'Joinville'),
	(5, 'Ryan', 'Tubarão');

ALTER TABLE TBCLIENTE ADD EMAIL VARCHAR(100); 

ALTER TABLE TBPRODUTO ADD ESTOQUE INT;

UPDATE TBCLIENTE SET CIDADE = 'TUBARÃO' WHERE ID_CLIENTE = 1;

UPDATE TBPRODUTO SET PRECO = 1000 WHERE PESO > 10;

DELETE FROM TBPRODUTO WHERE CDPRODUTO = 1;

DELETE FROM TBCLIENTE WHERE CIDADE = 'Joinville';

SELECT * FROM TBPRODUTO ORDER BY PRECO ASC;

SELECT * FROM TBCLIENTE ORDER BY NOME DESC;

SELECT SUM(PRECO) FROM TBPRODUTO;

SELECT CIDADE, COUNT(*) FROM TBCLIENTE GROUP BY CIDADE;



/*
ADICIONAR CLIENTE -
ADICIONAR ESTOQUE -
Atualize/Altere a cidade do cliente com id 1 -
Atualize/Altere todos preços dos produtos com peso maior 10 -
Delete o produto do id 1 -
Delete todos os clientes de uma cidade específica -
Liste todos os produtos ordenados por preço -
Liste todos os clientes em ordem alfabética de nome (decrescente) -
Mostre a soma dos preços dos produtos -
Conte quantos clientes existem por cidade
*/

