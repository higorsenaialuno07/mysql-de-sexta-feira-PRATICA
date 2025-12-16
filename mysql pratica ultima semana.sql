-- Criação do banco de dados
CREATE DATABASE praticamysql;
USE praticamysql;

-- =========================
-- Tabela CLIENTE
-- =========================
CREATE TABLE cliente (
    codCliente INT NOT NULL AUTO_INCREMENT,
    nomeCliente VARCHAR(50),
    email VARCHAR(100),
    dataCadastro DATE,
    CONSTRAINT pk_cliente PRIMARY KEY (codCliente)
);

SHOW TABLES;
DESCRIBE cliente;

-- =========================
-- Tabela FORNECEDOR
-- =========================
CREATE TABLE fornecedor (
    codFornecedor INT NOT NULL AUTO_INCREMENT,
    nomeFornecedor VARCHAR(100),
    cidade VARCHAR(100),
    CONSTRAINT pk_fornecedor PRIMARY KEY (codFornecedor)
);

SHOW TABLES;
DESCRIBE fornecedor;

-- =========================
-- Tabela PRODUTO
-- =========================
CREATE TABLE produto (
    codProduto INT NOT NULL AUTO_INCREMENT,
    nomeProduto VARCHAR(100),
    valorUnitario DECIMAL(10,2),
    codFornecedor INT,

    CONSTRAINT pk_produto PRIMARY KEY (codProduto),
    CONSTRAINT fk_produto_fornecedor
        FOREIGN KEY (codFornecedor)
        REFERENCES fornecedor(codFornecedor)
);

DESCRIBE produto;

-- =========================
-- Tabela PEDIDO
-- =========================
CREATE TABLE pedido (
    codPedido INT NOT NULL AUTO_INCREMENT,
    codCliente INT,
    dataPedido DATE,
    valorTotal DECIMAL(10,2),

    CONSTRAINT pk_pedido PRIMARY KEY (codPedido),
    CONSTRAINT fk_pedido_cliente
        FOREIGN KEY (codCliente)
        REFERENCES cliente(codCliente)
);

DESCRIBE pedido;

-- =========================
-- Tabela ITEM_PEDIDO
-- =========================
CREATE TABLE item_pedido (
    codPedido INT,
    codProduto INT,
    quantidade INT,
    precoVenda DECIMAL(10,2),

    CONSTRAINT fk_itempedido_pedido
        FOREIGN KEY (codPedido)
        REFERENCES pedido(codPedido),

    CONSTRAINT fk_itempedido_produto
        FOREIGN KEY (codProduto)
        REFERENCES produto(codProduto)
);

DESCRIBE item_pedido;

-- =========================
-- Tabela TRANSPORTADORA
-- =========================
CREATE TABLE transportadora (
    codTransportadora INT NOT NULL AUTO_INCREMENT,
    nomeTransportadora VARCHAR(200),
    cnpj VARCHAR(50),

    CONSTRAINT pk_transportadora PRIMARY KEY (codTransportadora)
);

DESCRIBE transportadora;

-- =========================
-- Tabela ENTREGA
-- =========================
CREATE TABLE entrega (
    codEntrega INT NOT NULL AUTO_INCREMENT,
    codPedido INT,
    codTransportadora INT,
    statusEntrega VARCHAR(100),
    dataEnvio DATE,

    CONSTRAINT pk_entrega PRIMARY KEY (codEntrega),

    CONSTRAINT fk_entrega_pedido
        FOREIGN KEY (codPedido)
        REFERENCES pedido(codPedido),

    CONSTRAINT fk_entrega_transportadora
        FOREIGN KEY (codTransportadora)
        REFERENCES transportadora(codTransportadora)
);

DESCRIBE entrega;


CREATE TABLE estoque (
    codEstoque INT NOT NULL AUTO_INCREMENT,
    codProduto INT NOT NULL,
    quantidadeAtual INT,
    localizacao VARCHAR(100),

    CONSTRAINT pk_estoque PRIMARY KEY (codEstoque),

    CONSTRAINT fkcodProduto2
        FOREIGN KEY (codProduto)
        REFERENCES produto(codProduto)
);

DESCRIBE estoque;

INSERT INTO cliente (nomeCliente, email, dataCadastro) VALUES
('Ana Silva','ana@gmail.com','2024-01-10'),
('Bruno Lima','bruno@gmail.com','2024-01-15'),
('Carlos Souza','carlos@gmail.com','2024-02-01'),
('Daniela Rocha','daniela@gmail.com','2024-02-05'),
('Eduardo Alves','edu@gmail.com','2024-02-20'),
('Fernanda Melo','fer@gmail.com','2024-03-01'),
('Gabriel Pires','gab@gmail.com','2024-03-10'),
('Helena Costa','helena@gmail.com','2024-03-20'),
('Igor Santos','igor@gmail.com','2024-04-01'),
('Julia Nunes','julia@gmail.com','2024-04-05'),
('Kevin Torres','kevin@gmail.com','2024-04-10'),
('Larissa Freitas','lari@gmail.com','2024-04-15'),
('Marcos Teixeira','marcos@gmail.com','2024-05-01'),
('Natalia Ribeiro','nat@gmail.com','2024-05-10'),
('Otavio Martins','otavio@gmail.com','2024-05-20'),
('Paula Azevedo','paula@gmail.com','2024-06-01'),
('Rafael Gomes','rafa@gmail.com','2024-06-10'),
('Sara Lopes','sara@gmail.com','2024-06-15'),
('Tiago Barros','tiago@gmail.com','2024-06-20'),
('Vanessa Cruz','van@gmail.com','2024-06-30');

INSERT INTO fornecedor (nomeFornecedor, cidade) VALUES
('Alpha Tech','São Paulo'),
('Beta Info','Rio de Janeiro'),
('Gamma Ltda','Belo Horizonte'),
('Delta Systems','Curitiba'),
('Epsilon Corp','São Paulo'),
('Fornecedor 6','Cidade A'),
('Fornecedor 7','Cidade B'),
('Fornecedor 8','Cidade C'),
('Fornecedor 9','São Paulo'),
('Fornecedor 10','Rio de Janeiro'),
('Fornecedor 11','Belo Horizonte'),
('Fornecedor 12','Curitiba'),
('Fornecedor 13','Cidade A'),
('Fornecedor 14','Cidade B'),
('Fornecedor 15','Cidade C'),
('Fornecedor 16','São Paulo'),
('Fornecedor 17','Rio de Janeiro'),
('Fornecedor 18','Belo Horizonte'),
('Fornecedor 19','Curitiba'),
('Fornecedor 20','Cidade A');

INSERT INTO produto (nomeProduto, valorUnitario, codFornecedor) VALUES
('Mouse',50.00,1),
('Teclado',80.00,1),
('Monitor',900.00,2),
('Notebook',3500.00,3),
('Impressora',1200.00,4),
('HD Externo',400.00,5),
('Pendrive',40.00,6),
('Webcam',250.00,7),
('Fone',150.00,8),
('Cabo HDMI',30.00,9),
('SSD',600.00,10),
('Placa-mãe',850.00,11),
('Processador',1500.00,12),
('Memória RAM',300.00,13),
('Fonte',500.00,14),
('Gabinete',450.00,15),
('Roteador',320.00,16),
('Switch',700.00,17),
('Scanner',1100.00,18),
('Tablet',1800.00,19);

INSERT INTO pedido (codCliente, dataPedido, valorTotal) VALUES
(1,'2025-01-05',600.00),
(2,'2025-01-10',1200.00),
(3,'2025-01-15',300.00),
(4,'2025-02-01',900.00),
(5,'2025-02-05',1500.00),
(6,'2025-02-10',700.00),
(7,'2025-02-15',400.00),
(8,'2025-03-01',2000.00),
(9,'2025-03-05',850.00),
(10,'2025-03-10',950.00),
(11,'2025-03-15',1100.00),
(12,'2025-04-01',1300.00),
(13,'2025-04-05',500.00),
(14,'2025-04-10',650.00),
(15,'2025-04-15',750.00),
(16,'2025-05-01',1800.00),
(17,'2025-05-05',2200.00),
(18,'2025-05-10',900.00),
(19,'2025-05-15',1000.00),
(20,'2025-05-20',1400.00);

INSERT INTO item_pedido (codPedido, codProduto, quantidade, precoVenda) VALUES
(1,1,2,50.00),(2,3,1,900.00),(3,2,1,80.00),(4,4,1,3500.00),
(5,5,1,1200.00),(6,6,2,400.00),(7,7,3,40.00),(8,8,2,250.00),
(9,9,1,150.00),(10,10,4,30.00),(11,11,1,600.00),(12,12,1,850.00),
(13,13,1,1500.00),(14,14,2,300.00),(15,15,1,500.00),(16,16,1,450.00),
(17,17,2,320.00),(18,18,1,700.00),(19,19,1,1100.00),(20,20,1,1800.00);

INSERT INTO transportadora (nomeTransportadora, cnpj) VALUES
('TransLog','11'),
('Entrega Rápida','22'),
('FastShip','33'),
('Corre Express','44'),
('MoveCargo','55'),
('Trans A','66'),
('Trans B','77'),
('Trans C','88'),
('Trans D','99'),
('Trans E','101'),
('Trans F','102'),
('Trans G','103'),
('Trans H','104'),
('Trans I','105'),
('Trans J','106'),
('Trans K','107'),
('Trans L','108'),
('Trans M','109'),
('Trans N','110'),
('Trans O','111');

INSERT INTO entrega (codPedido, codTransportadora, statusEntrega, dataEnvio) VALUES
(1,1,'Entregue','2025-01-06'),
(2,2,'Enviado','2025-01-11'),
(3,3,'Cancelado','2025-01-16'),
(4,4,'Entregue','2025-02-02'),
(5,5,'Enviado','2025-02-06'),
(6,6,'Entregue','2025-02-11'),
(7,7,'Enviado','2025-02-16'),
(8,8,'Entregue','2025-03-02'),
(9,9,'Enviado','2025-03-06'),
(10,10,'Entregue','2025-03-11'),
(11,11,'Enviado','2025-03-16'),
(12,12,'Entregue','2025-04-02'),
(13,13,'Cancelado','2025-04-06'),
(14,14,'Enviado','2025-04-11'),
(15,15,'Entregue','2025-04-16'),
(16,16,'Enviado','2025-05-02'),
(17,17,'Entregue','2025-05-06'),
(18,18,'Enviado','2025-05-11'),
(19,19,'Entregue','2025-05-16'),
(20,20,'Enviado','2025-05-21');

INSERT INTO estoque (codProduto, quantidadeAtual, localizacao) VALUES
(1,50,'A1'),(2,40,'A1'),(3,30,'A2'),(4,20,'A2'),
(5,15,'B1'),(6,25,'B1'),(7,60,'B2'),(8,35,'B2'),
(9,45,'C1'),(10,70,'C1'),(11,10,'C2'),(12,12,'C2'),
(13,18,'D1'),(14,22,'D1'),(15,28,'D2'),(16,33,'D2'),
(17,40,'E1'),(18,14,'E1'),(19,16,'E2'),(20,9,'E2');

ALTER TABLE produto
ADD descontoMaximo DECIMAL(5,2);

UPDATE produto
SET valorUnitario = valorUnitario * 1.10
WHERE codFornecedor = 5
AND valorUnitario < 100.00;

DELETE FROM fornecedor
WHERE cidade = 'Cidade A'
OR nomeFornecedor LIKE 'B%';

SELECT codCliente AS Identificador, email
FROM cliente
ORDER BY dataCadastro ASC;

SELECT nomeCliente, dataCadastro
FROM cliente
WHERE dataCadastro BETWEEN '2024-01-01' AND '2024-12-31';

SELECT nomeProduto, valorUnitario
FROM produto
WHERE nomeProduto NOT LIKE '%Notebook%'
AND valorUnitario > 500.00;

SELECT nomeFornecedor, cidade
FROM fornecedor
WHERE cidade IN ('São Paulo', 'Rio de Janeiro', 'Belo Horizonte');

SELECT nomeTransportadora
FROM transportadora
WHERE codTransportadora NOT IN (1, 5, 10, 15);

SELECT c.nomeCliente, p.codPedido, p.valorTotal
FROM cliente c
INNER JOIN pedido p ON c.codCliente = p.codCliente
WHERE p.valorTotal > 500.00;

SELECT pr.nomeProduto, f.nomeFornecedor, f.cidade
FROM produto pr
INNER JOIN fornecedor f ON pr.codFornecedor = f.codFornecedor
ORDER BY f.nomeFornecedor DESC;

SELECT p.codPedido, pr.nomeProduto, i.quantidade
FROM pedido p
INNER JOIN item_pedido i ON p.codPedido = i.codPedido
INNER JOIN produto pr ON i.codProduto = pr.codProduto
WHERE p.dataPedido > '2025-01-01'
AND i.quantidade > 2;

SELECT 
    c.nomeCliente, 
    pr.nomeProduto, 
    p.dataPedido
FROM cliente c
INNER JOIN pedido p ON c.codCliente = p.codCliente
INNER JOIN item_pedido i ON p.codPedido = i.codPedido
INNER JOIN produto pr ON i.codProduto = pr.codProduto
WHERE pr.codProduto = 15;

SELECT codFornecedor, COUNT(DISTINCT codProduto) AS ProdutosFornecidos
FROM produto
GROUP BY codFornecedor;

SELECT f.cidade, MIN(p.valorUnitario) AS ProdutoMaisBarato
FROM fornecedor f
INNER JOIN produto p ON f.codFornecedor = p.codFornecedor
GROUP BY f.cidade;

SELECT localizacao, MAX(quantidadeAtual) AS EstoqueMax
FROM estoque
GROUP BY localizacao;

SELECT c.nomeCliente, t.nomeTransportadora
FROM cliente c
INNER JOIN pedido p ON c.codCliente = p.codCliente
INNER JOIN entrega e ON p.codPedido = e.codPedido
INNER JOIN transportadora t ON e.codTransportadora = t.codTransportadora
WHERE e.statusEntrega <> 'Entregue'
AND t.codTransportadora <> 7;

SELECT t.nomeTransportadora, e.statusEntrega
FROM entrega e
INNER JOIN transportadora t ON e.codTransportadora = t.codTransportadora
WHERE t.nomeTransportadora LIKE 'T%'
AND e.codEntrega BETWEEN 100 AND 200;

SELECT c.nomeCliente, pr.nomeProduto, p.dataPedido, e.statusEntrega
FROM cliente c
INNER JOIN pedido p ON c.codCliente = p.codCliente
INNER JOIN item_pedido i ON p.codPedido = i.codPedido
INNER JOIN produto pr ON i.codProduto = pr.codProduto
INNER JOIN entrega e ON p.codPedido = e.codPedido
WHERE pr.codProduto IN (2, 4, 6)
ORDER BY e.dataEnvio DESC;

SELECT codPedido,
SUM(precoVenda * quantidade) AS FaturamentoBruto
FROM item_pedido
GROUP BY codPedido;

SELECT codCliente, AVG(valorTotal) AS TicketMedio
FROM pedido
GROUP BY codCliente;

SELECT c.nomeCliente, p.dataPedido, e.statusEntrega
FROM cliente c
INNER JOIN pedido p ON c.codCliente = p.codCliente
INNER JOIN entrega e ON p.codPedido = e.codPedido
WHERE c.nomeCliente NOT LIKE '%Junior%'
OR e.statusEntrega <> 'Enviado';

SELECT pr.nomeProduto, f.nomeFornecedor, e.quantidadeAtual
FROM produto pr
INNER JOIN fornecedor f ON pr.codFornecedor = f.codFornecedor
INNER JOIN estoque e ON pr.codProduto = e.codProduto
ORDER BY f.nomeFornecedor ASC, e.quantidadeAtual DESC;

SELECT c.nomeCliente, pr.nomeProduto, i.precoVenda
FROM cliente c
INNER JOIN pedido p ON c.codCliente = p.codCliente
INNER JOIN item_pedido i ON p.codPedido = i.codPedido
INNER JOIN produto pr ON i.codProduto = pr.codProduto
WHERE p.dataPedido BETWEEN '2025-03-01' AND '2025-05-31'
AND i.precoVenda > 200.00;

SELECT MONTH(dataPedido) AS Mes,
COUNT(DISTINCT codCliente) AS TotalClientes
FROM pedido
GROUP BY MONTH(dataPedido);

UPDATE estoque
SET quantidadeAtual = 0
WHERE codProduto IN (7, 8, 9, 11);

SELECT nomeCliente, dataPedido
FROM cliente c
INNER JOIN pedido p ON c.codCliente = p.codCliente
WHERE email LIKE '%@gmail.com'
AND c.codCliente NOT IN (1, 2, 3);

SELECT pr.nomeProduto, MIN(i.precoVenda) AS MenorPrecoHistorico
FROM produto pr
INNER JOIN item_pedido i ON pr.codProduto = i.codProduto
GROUP BY pr.nomeProduto;

SELECT c.nomeCliente, pr.nomeProduto, t.nomeTransportadora, e.statusEntrega
FROM cliente c
INNER JOIN pedido p ON c.codCliente = p.codCliente
INNER JOIN item_pedido i ON p.codPedido = i.codPedido
INNER JOIN produto pr ON i.codProduto = pr.codProduto
INNER JOIN entrega e ON p.codPedido = e.codPedido
INNER JOIN transportadora t ON e.codTransportadora = t.codTransportadora
WHERE e.statusEntrega = 'Cancelado'
OR t.nomeTransportadora = 'Entrega Rápida';














