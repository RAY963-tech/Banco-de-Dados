CREATE DATABASE db_construindo_vidas;
USE db_construindo_vidas;

CREATE TABLE tb_categorias (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    descricao VARCHAR(255) NOT NULL
);

CREATE TABLE tb_produtos (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(255) NOT NULL,
    preco DECIMAL(8,2) NOT NULL,
    estoque INT NOT NULL,
    categoria_id BIGINT,
    FOREIGN KEY (categoria_id) REFERENCES tb_categorias(id)
);

INSERT INTO tb_categorias (nome, descricao) VALUES
("Hidráulica", "Produtos para encanamento"),
("Elétrica", "Materiais elétricos"),
("Tintas", "Tintas e acessórios"),
("Ferramentas", "Ferramentas em geral"),
("Construção", "Materiais de obra");

INSERT INTO tb_produtos (nome, preco, estoque, categoria_id) VALUES
("Cano PVC", 120.00, 50, 1),
("Fio Elétrico", 90.00, 100, 2),
("Tinta Branca", 150.00, 30, 3),
("Martelo", 75.00, 40, 4),
("Cimento", 45.00, 200, 5),
("Chave de Fenda", 35.00, 60, 4),
("Torneira", 130.00, 25, 1),
("Disjuntor", 80.00, 70, 2);

SELECT * FROM tb_produtos WHERE preco > 100;
SELECT * FROM tb_produtos WHERE preco BETWEEN 70 AND 150;
SELECT * FROM tb_produtos WHERE nome LIKE "%C%";
SELECT p.*, c.nome AS categoria
FROM tb_produtos p
INNER JOIN tb_categorias c ON p.categoria_id = c.id;
SELECT p.*, c.nome AS categoria
FROM tb_produtos p
INNER JOIN tb_categorias c ON p.categoria_id = c.id
WHERE c.nome = "Hidráulica";
