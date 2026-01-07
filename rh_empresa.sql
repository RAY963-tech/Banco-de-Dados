#Crie um banco de dados para um serviço de RH de uma empresa
CREATE DATABASE rh_empresa;
USE rh_empresa;

#Criar a tabela de colaboradores com 5 atributos
CREATE TABLE tb_colaboradores(
id INT AUTO_INCREMENT PRIMARY KEY,
nome VARCHAR(100),
cargo VARCHAR(50),
departamento VARCHAR(50),
salario DECIMAL(10,2)
);

# Tabela no mínimo 5 dados (registros).
INSERT INTO tb_colaboradores (nome, cargo, departamento, salario) 
VALUES("Ana Silva", "Analista", "Financeiro", 2500.00);

INSERT INTO tb_colaboradores (nome, cargo, departamento, salario) 
VALUES("Bruno Santos", "Assistente", "RH", 1800.00);

INSERT INTO tb_colaboradores (nome, cargo, departamento, salario) 
VALUES("Carla Oliveira", "Desenvolvedora", "TI", 3500.00);

INSERT INTO tb_colaboradores (nome, cargo, departamento, salario) 
VALUES("Daniel Costa", "Auxiliar", "Logística", 1500.00);

INSERT INTO tb_colaboradores (nome, cargo, departamento, salario) 
VALUES("Eduarda Lima", "Coordenadora", "Marketing", 2800.00);

#SELECT que retorne todes os colaboradores com o salário maior do que 2000
SELECT * 
FROM tb_colaboradores
WHERE salario > 2000;

#SELECT que retorne todes os colaboradores com o salário menor do que 2000
SELECT * 
FROM tb_colaboradores
WHERE salario < 2000;

# Atualize um registro desta tabela através de uma query de atualização.
UPDATE tb_colaboradores
SET salario = 2200.00
WHERE id = 2;

