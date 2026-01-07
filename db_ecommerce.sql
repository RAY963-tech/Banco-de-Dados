# Criar o banco de dados
CREATE DATABASE db_ecommerce;
USE db_ecommerce;

# Criar a tabela de produtos (5 atributos)
CREATE TABLE tb_produtos(
id BIGINT AUTO_INCREMENT,
nome VARCHAR(100) NOT NULL,
categoria VARCHAR(50),
preco DECIMAL(10,2) NOT NULL,
estoque INT,
PRIMARY KEY (id)
);

#Inserir no mínimo 8 produtos
INSERT INTO tb_produtos (nome, categoria, preco, estoque) VALUES
("Notebook Dell", "Informática", 4500.00, 10),
("Smartphone Samsung", "Eletrônicos", 2800.00, 15),
("Fone Bluetooth", "Acessórios", 350.00, 30),
("Teclado Mecânico", "Informática", 600.00, 20),
("Mouse Gamer", "Acessórios", 250.00, 25),
("Notebook Acer", "Informática", 3200.00, 7),
("Cadeira Gamer", "Móveis", 900.00, 12),
("Caixa de Som JBL", "Eletrônicos", 480.00, 18);

SELECT * FROM tb_produtos
WHERE preco > 500;

SELECT * FROM tb_produtos
WHERE preco < 500;

UPDATE tb_produtos
SET preco = 550.00
WHERE id = 5;
