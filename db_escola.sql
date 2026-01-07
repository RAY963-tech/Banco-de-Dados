#Criar o banco de dados
CREATE DATABASE db_escola;
USE db_escola;

#Criar a tabela tb_estudantes
CREATE TABLE tb_estudantes(
id BIGINT AUTO_INCREMENT,
nome VARCHAR(100),
idade INT,
serie VARCHAR(20),
nota DECIMAL(3,1),
PRIMARY KEY (id)
);

#Inserir no mínimo 8 estudantes
INSERT INTO tb_estudantes (nome, idade, serie, nota) VALUES
('Ana Paula', 14, '9º ano', 8.5),
('Bruno Silva', 15, '1º ano EM', 6.8),
('Carla Souza', 13, '8º ano', 7.2),
('Daniel Lima', 16, '2º ano EM', 5.9),
('Eduarda Rocha', 14, '9º ano', 9.0),
('Felipe Alves', 15, '1º ano EM', 6.5),
('Gabriela Santos', 13, '8º ano', 7.8),
('Henrique Costa', 16, '2º ano EM', 4.7);

#SELECT — estudantes com nota MAIOR que 7.0
SELECT * FROM tb_estudantes
WHERE nota > 7.0;

#SELECT — estudantes com nota MENOR que 7.0
SELECT * FROM tb_estudantes
WHERE nota < 7.0;

#UPDATE — atualizar UM registro
SELECT id, nome, nota FROM tb_estudantes;

UPDATE tb_estudantes
SET nota = 7.5
WHERE id = 2;
