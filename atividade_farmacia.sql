CREATE DATABASE db_farmacia_bem_estar;
USE db_farmacia_bem_estar;

CREATE TABLE tb_categorias (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    descricao VARCHAR(255) NOT NULL
);

CREATE TABLE tb_produtos (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    preco DECIMAL(10,2) NOT NULL,
    estoque INT NOT NULL,
    categoria_id BIGINT,
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

INSERT INTO tb_categorias (nome, descricao) VALUES
("Medicamentos", "Remédios em geral"),
("Cosméticos", "Beleza e cuidados"),
("Higiene", "Higiene pessoal"),
("Vitaminas", "Vitaminas e suplementos"),
("Infantil", "Produtos infantis");

INSERT INTO tb_produtos (nome, preco, estoque, categoria_id) VALUES
("Paracetamol", 12.00, 100, 1),
("Shampoo", 28.00, 50, 2),
("Sabonete", 4.50, 200, 3),
("Vitamina C", 35.00, 80, 4),
("Fralda", 60.00, 40, 5),
("Protetor Solar", 75.00, 30, 2),
("Creme Dental", 6.00, 150, 3),
("Dipirona", 9.00, 120, 1);

SELECT * FROM tb_produtos WHERE preco > 50;
SELECT * FROM tb_produtos WHERE preco BETWEEN 5 AND 60;
SELECT * FROM tb_produtos WHERE nome LIKE "%C%";
SELECT p.*, c.nome AS categoria
FROM tb_produtos p
INNER JOIN tb_categorias c ON p.categoria_id = c.id;
SELECT p.*, c.nome AS categoria
FROM tb_produtos p
INNER JOIN tb_categorias c ON p.categoria_id = c.id
WHERE c.nome = "Cosméticos";
