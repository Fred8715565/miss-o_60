-- ==========================================================
-- FASE 1: CRIANDO AS TABELAS
-- ==========================================================
CREATE TABLE Endereco (
    codigo_endereco INT PRIMARY KEY,
    cep VARCHAR(10),
    rua VARCHAR(100),
    numero INT,
    bairro VARCHAR(50),
    cidade VARCHAR(50),
    estado CHAR(2)
);

CREATE TABLE Cliente (
    cpf VARCHAR(14) PRIMARY KEY,
    nome VARCHAR(100),
    rg VARCHAR(15),
    fk_codigo_endereco INT,
    data_nascimento DATE,
    FOREIGN KEY (fk_codigo_endereco) REFERENCES Endereco(codigo_endereco)
);

CREATE TABLE Produto (
    codigo INT PRIMARY KEY,
    nome_produto VARCHAR(100),
    descricao TEXT,
    quantidade INT,
    preco_unitario DECIMAL(10,2)
);

CREATE TABLE compra (
    fk_cpf_cliente VARCHAR(14),
    fk_codigo_produto INT,
    data_hora_compra DATETIME,
    valor_total_compra DECIMAL(10,2),
    PRIMARY KEY (fk_cpf_cliente, fk_codigo_produto, data_hora_compra),
    FOREIGN KEY (fk_cpf_cliente) REFERENCES Cliente(cpf),
    FOREIGN KEY (fk_codigo_produto) REFERENCES Produto(codigo)
);

-- ==========================================================
-- FASE 2: INSERINDO DADOS
-- ==========================================================
INSERT INTO Endereco VALUES 
(1, '29100-001', 'Rua A', 10, 'Centro', 'Vila Velha', 'ES'),
(2, '29100-002', 'Rua B', 20, 'Glória', 'Vila Velha', 'ES'),
(3, '29100-003', 'Rua C', 30, 'Itapuã', 'Vila Velha', 'ES'),
(4, '29100-004', 'Rua D', 40, 'Coqueiral', 'Vila Velha', 'ES'),
(5, '29100-005', 'Rua E', 50, 'Praia da Costa', 'Vila Velha', 'ES'),
(6, '29100-006', 'Rua F', 60, 'Gaivotas', 'Vila Velha', 'ES'),
(7, '29100-007', 'Rua G', 70, 'Soteco', 'Vila Velha', 'ES'),
(8, '29100-008', 'Rua H', 80, 'Ibes', 'Vila Velha', 'ES'),
(9, '29100-009', 'Rua I', 90, 'Aribiri', 'Vila Velha', 'ES'),
(10, '29100-010', 'Rua J', 100, 'Prainha', 'Vila Velha', 'ES');

INSERT INTO Cliente VALUES 
('111.111.111-11', 'Ana Silva', '1.111.111', 1, '1990-01-01'),
('222.222.222-22', 'Bruno Souza', '2.222.222', 2, '1991-02-02'),
('333.333.333-33', 'Carla Dias', '3.333.333', 3, '1992-03-03'),
('444.444.444-44', 'Daniel Alves', '4.444.444', 4, '1993-04-04'),
('555.555.555-55', 'Elena Rocha', '5.555.555', 5, '1994-05-05'),
('666.666.666-66', 'Fabio Lima', '6.666.666', 6, '1995-06-06'),
('777.777.777-77', 'Gisele B', '7.777.777', 7, '1996-07-07'),
('888.888.888-88', 'Hugo Costa', '8.888.888', 8, '1997-08-08'),
('999.999.999-99', 'Igor Santos', '9.999.999', 9, '1998-09-09'),
('000.000.000-00', 'Julia Paes', '10.101.101', 10, '1999-10-10');

INSERT INTO Produto VALUES 
(1, 'Teclado', 'Teclado Mecânico', 50, 150.00),
(2, 'Mouse', 'Mouse Gamer', 100, 80.00),
(3, 'Monitor', 'Monitor 24pol', 20, 900.00),
(4, 'Webcam', 'Full HD 1080p', 30, 250.00),
(5, 'Headset', 'Som Surround', 40, 190.00),
(6, 'SSD 240GB', 'Sata III', 60, 220.00),
(7, 'SSD 480GB', 'Sata III', 40, 350.00),
(8, 'Memória RAM 8GB', 'DDR4', 80, 210.00),
(9, 'Processador i5', '10th Gen', 15, 1200.00),
(10, 'Placa Mãe', 'B450M', 12, 600.00),
(11, 'Gabinete', 'Mid Tower', 25, 300.00),
(12, 'Fonte 500W', '80 Plus Bronze', 35, 380.00),
(13, 'Cabo HDMI', '2 metros', 200, 25.00),
(14, 'Pendrive 32GB', 'USB 3.0', 150, 45.00),
(15, 'Roteador Wi-Fi', 'AC1200', 45, 280.00),
(16, 'Mousepad', 'Extra Grande', 90, 60.00),
(17, 'Suporte Monitor', 'Pistão a Gás', 20, 180.00),
(18, 'Cadeira Gamer', 'Ergonômica', 10, 1500.00),
(19, 'Microfone', 'Condensador', 15, 450.00),
(20, 'Filtro de Linha', '8 tomadas', 100, 55.00);

INSERT INTO compra VALUES 
('111.111.111-11', 1, '2025-04-10 10:00:00', 150.00),
('222.222.222-22', 2, '2025-04-12 11:30:00', 80.00),
('333.333.333-33', 3, '2025-05-01 14:20:00', 900.00),
('444.444.444-44', 4, '2025-04-15 09:00:00', 250.00),
('555.555.555-55', 5, '2025-04-20 16:45:00', 190.00),
('666.666.666-66', 6, '2025-06-10 10:00:00', 220.00),
('777.777.777-77', 7, '2025-04-25 11:00:00', 350.00),
('888.888.888-88', 8, '2025-07-12 15:00:00', 210.00),
('999.999.999-99', 9, '2025-04-05 13:00:00', 1200.00),
('000.000.000-00', 10, '2025-08-20 17:00:00', 600.00),
('111.111.111-11', 11, '2025-04-30 08:00:00', 300.00),
('222.222.222-22', 12, '2025-09-05 09:30:00', 380.00),
('333.333.333-33', 13, '2025-04-02 10:00:00', 25.00),
('444.444.444-44', 14, '2025-10-15 14:00:00', 45.00),
('555.555.555-55', 15, '2025-11-20 15:30:00', 280.00),
('666.666.666-66', 16, '2025-12-25 10:00:00', 60.00),
('777.777.777-77', 17, '2026-01-10 12:00:00', 180.00),
('888.888.888-88', 18, '2026-02-15 14:00:00', 1500.00),
('999.999.999-99', 19, '2026-03-20 16:00:00', 450.00),
('000.000.000-00', 20, '2026-04-24 09:00:00', 55.00);

-- ==========================================================
-- FASE 3: SELECTS INICIAIS
-- ==========================================================
SELECT * FROM Cliente;
SELECT * FROM Endereco;
SELECT * FROM Produto;
SELECT * FROM compra;

-- ==========================================================
-- FASE 4: ALTERANDO (Ajustado para SQLite)
-- ==========================================================
ALTER TABLE Endereco RENAME COLUMN rua TO logradouro;
ALTER TABLE Produto RENAME COLUMN nome_produto TO nome;
ALTER TABLE Produto RENAME COLUMN descricao TO descricao_curta;
ALTER TABLE compra RENAME COLUMN valor_total_compra TO valor_total;

-- ==========================================================
-- FASE 5: UPDATES
-- ==========================================================
UPDATE compra SET valor_total = valor_total * 0.90 WHERE valor_total > 199.00;
UPDATE Produto SET preco_unitario = preco_unitario * 1.05;

-- ==========================================================
-- FASE 6: SELECTS COM FILTRO (Ajustado MONTH -> strftime)
-- ==========================================================
SELECT * FROM compra WHERE valor_total > 200.00;

-- Filtro de Abril corrigido para SQLite
SELECT * FROM compra WHERE strftime('%m', data_hora_compra) = '04';

SELECT nome, quantidade, preco_unitario FROM Produto WHERE preco_unitario < 99.90;

-- ==========================================================
-- FASE 7 & 8: DELETE E VERIFICAÇÃO FINAL
-- ==========================================================
DELETE FROM compra WHERE data_hora_compra < '2026-01-01';

SELECT * FROM compra;
SELECT * FROM Produto;
