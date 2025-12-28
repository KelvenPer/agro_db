INSERT INTO TBL_PRODUTOR (NOME, CPF_CNPJ, REGIAO, TELEFONE, EMAIL)
VALUES
('João Silva', '12345678901', 'Triângulo Mineiro', '(34) 99999-1111', 'joao.silva@agro.com'),
('Maria Oliveira', '98765432100', 'Sul de Minas', '(35) 98888-2222', 'maria.oliveira@agro.com'),
('Carlos Souza', '11223344556', 'Centro-Oeste', '(62) 97777-3333', 'carlos.souza@agro.com');


INSERT INTO TBL_CULTURA (ID_PRODUTOR, TIPO_CULTURA, AREA_HECTARES, STATUS, SAFRA_ANO)
VALUES
(1, 'Milho', 50.5, 'Plantado', 2025),
(1, 'Soja', 30.0, 'Colhido', 2024),
(2, 'Café', 15.0, 'Plantado', 2025),
(3, 'Algodão', 40.0, 'Plantado', 2025);


INSERT INTO TBL_REBANHO (ID_PRODUTOR, TIPO_ANIMAL, QUANTIDADE, FINALIDADE)
VALUES
(1, 'Bovino', 120, 'Corte'),
(1, 'Suíno', 50, 'Cria'),
(2, 'Bovino', 80, 'Leite'),
(3, 'Aves', 500, 'Ovos');


INSERT INTO TBL_VENDA (ID_PRODUTOR, PRODUTO, QUANTIDADE, VALOR_TOTAL, DATA_VENDA)
VALUES
(1, 'Milho', 2000.00, 40000.00, '2025-11-15'),
(2, 'Café', 500.00, 25000.00, '2025-12-01'),
(3, 'Algodão', 1000.00, 60000.00, '2025-12-10'),
(1, 'Suíno', 30.00, 15000.00, '2025-12-20');


INSERT INTO TBL_ESTOQUE (ID_PRODUTOR, ITEM, QUANTIDADE, UNIDADE)
VALUES
(1, 'Sementes de Milho', 200, 'kg'),
(1, 'Ração Bovinos', 500, 'kg'),
(2, 'Adubo Orgânico', 100, 'sacas'),
(3, 'Vacina Aftosa', 50, 'doses');


