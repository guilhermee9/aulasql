-- =====================================================================
-- SEED: autopecas_db (MySQL 8+)
-- Conteúdo: Inserts de exemplo para o esquema de Autopeças
-- =====================================================================

-- USE autopecas_db;

START TRANSACTION;

-- =========================
-- CLIENTES
-- =========================
INSERT INTO clients (idClient, Fname, Minit, Lname, CPF, Email, Phone, Address) VALUES
(1, 'João', 'A', 'Silva',  '12345678901', 'joao.silva@email.com',  '41999999999', 'Rua das Acácias, 100 - Centro'),
(2, 'Maria','B', 'Souza',  '23456789012', 'maria.souza@email.com', '41988887777', 'Av. Brasil, 200 - Jardim'),
(3, 'Pedro','C', 'Lima',   '34567890123', 'pedro.lima@email.com',  '41977776666', 'Rua Pinheiros, 350 - Cristo Rei'),
(4, 'Ana',  'D', 'Costa',  '45678901234', 'ana.costa@email.com',   '41966665555', 'Rua XV de Novembro, 12 - Centro'),
(5, 'Lucas','E', 'Pereira','56789012345', 'lucas.pereira@email.com','41955554444', 'Rua São José, 45 - Vila Nova'),
(6, 'Carla','F', 'Santos', '67890123456', 'carla.santos@email.com','41944443333', 'Rua das Indústrias, 1000 - Distrito'),
(7, 'Bruno','G', 'Alves',  '78901234567', 'bruno.alves@email.com', '41933332222', 'Av. Paraná, 890 - Centro'),
(8, 'Fernanda','H','Rocha','89012345678','fernanda.rocha@email.com','41922221111','Rua Curitiba, 555 - Alto da Glória');

-- =========================
-- MODELOS DE VEÍCULO
-- =========================
INSERT INTO vehicleModel (idModel, make, model, yearStart, yearEnd, engine) VALUES
(1,  'Toyota','Corolla', 2014, 2022, '2.0'),
(2,  'Toyota','Hilux',   2016, NULL, '2.8'),
(3,  'Honda', 'Civic',   2012, 2016, '1.8'),
(4,  'Honda', 'HR-V',    2015, NULL, '1.8'),
(5,  'VW',    'Gol',     2009, 2014, '1.6'),
(6,  'VW',    'Polo',    2018, NULL, '1.0 TSI'),
(7,  'GM',    'Onix',    2019, NULL, '1.0'),
(8,  'Fiat',  'Strada',  2014, NULL, '1.4'),
(9,  'Fiat',  'Toro',    2016, NULL, '2.0'),
(10, 'Ford',  'Ranger',  2017, NULL, '3.2'),
(11, 'Renault','Duster', 2012, 2015, '2.0'),
(12, 'Jeep',  'Renegade',2015, NULL, '1.8');

-- =========================
-- PEÇAS (PRODUTOS)
-- =========================
INSERT INTO part (idPart, name, brand, category, oemCode, unitPrice, costUnit, weightKg, warrantyMonths) VALUES
(1,  'Filtro de Óleo',                 'Bosch',   'Motor',        'BO-FO-001',  35.90, 22.00, 0.300,  6),
(2,  'Filtro de Ar',                   'Mahle',   'Motor',        'MA-FA-002',  49.90, 28.00, 0.350,  6),
(3,  'Pastilha de Freio Dianteira',    'TRW',     'Freios',       'TRW-PF-003', 249.90,160.00, 1.200, 12),
(4,  'Disco de Freio Dianteiro',       'Fremax',  'Freios',       'FRX-DF-004', 389.90,260.00, 7.500, 12),
(5,  'Amortecedor Dianteiro',          'Cofap',   'Suspensão',    'CFP-AM-005', 599.90,420.00, 6.000, 12),
(6,  'Kit Embreagem',                  'LuK',     'Transmissão',  'LUK-KE-006', 899.90,700.00, 8.000, 12),
(7,  'Bateria 60Ah',                   'Moura',   'Elétrica',     'MRA-BT-007', 699.90,520.00,14.000, 24),
(8,  'Farol Esquerdo',                 'Arteb',   'Carroceria',   'ATB-FL-008', 899.00,650.00, 3.500, 12),
(9,  'Lâmpada H7',                     'Osram',   'Elétrica',     'OSR-LP-009',  29.90, 12.00, 0.050,  6),
(10, 'Sensor de Oxigênio',             'NGK',     'Motor',        'NGK-SO-010', 329.00,240.00, 0.400, 12),
(11, 'Aditivo para Radiador',          'Valeo',   'Acessórios',   'VLO-AD-011',  59.90, 30.00, 1.000, 12),
(12, 'Óleo 5W30 Sintético 1L',         'Ipiranga','Lubrificantes','IPI-OL-012',  39.90, 24.00, 1.000,  0),
(13, 'Correia Dentada',                'Gates',   'Motor',        'GTS-CD-013', 149.90, 95.00, 0.600, 12),
(14, 'Jogo de Velas',                  'NGK',     'Motor',        'NGK-JV-014', 129.90, 80.00, 0.500, 12),
(15, 'Pastilha de Freio Traseira',     'Bosch',   'Freios',       'BOS-PF-015', 219.90,150.00, 1.000, 12),
(16, 'Bucha da Bandeja',               'Axios',   'Suspensão',    'AXS-BB-016',  89.90, 55.00, 0.700, 12),
(17, 'Alternador Remanufaturado',      'Bosch',   'Elétrica',     'BOS-AL-017',1299.00,950.00, 6.000, 12),
(18, 'Para-choque Dianteiro',          'Original','Carroceria',   'ORG-PC-018',1199.00,900.00, 9.000, 12),
(19, 'Jogo de Tapetes Carpete',        'Universal','Acessórios',  'UNI-TP-019', 119.90, 60.00, 2.000, 12),
(20, 'Fluido de Freio DOT4',           'TRW',     'Freios',       'TRW-FF-020',  34.90, 18.00, 0.900, 12),
(21, 'Cubo de Roda Traseiro',          'SKF',     'Suspensão',    'SKF-CR-021', 249.90,180.00, 3.000, 12),
(22, 'Kit Correia Poly-V',             'Dayco',   'Motor',        'DYC-PV-022', 179.90,120.00, 0.800, 12),
(23, 'Bobina de Ignição',              'Delphi',  'Elétrica',     'DLP-BI-023', 289.90,210.00, 0.900, 12),
(24, 'Sensor ABS Dianteiro',           'Bosch',   'Elétrica',     'BOS-SA-024', 199.90,130.00, 0.600, 12),
(25, 'Estopa de Limpeza',              'Universal','Acessórios',  'UNI-ES-025',  19.90,  8.00, 0.200,  0),
(26, 'Filtro de Combustível',          'UFI',     'Motor',        'UFI-FC-026',  79.90, 50.00, 0.400,  6),
(27, 'Kit Juntas do Motor',            'Sabó',    'Motor',        'SBO-KJ-027', 349.90,250.00, 1.500, 12),
(28, 'Terminal de Direção',            'Nakata',  'Suspensão',    'NKT-TD-028', 109.90, 75.00, 0.700, 12),
(29, 'Bomba de Combustível',           'Bosch',   'Elétrica',     'BOS-BC-029', 499.90,360.00, 2.200, 12),
(30, 'Kit Corrente do Comando',        'DID',     'Motor',        'DID-KC-030', 399.90,280.00, 1.800, 12);

-- =========================
-- FORNECEDORES
-- =========================
INSERT INTO supplier (idSupplier, SocialName, CNPJ, contact, Email) VALUES
(1, 'AutoSup Brasil Distribuidora Ltda', '11222333000100', '41987654321', 'contato@autosup.com.br'),
(2, 'Distribuidora Cofap S.A.',          '22333444000111', '41987650002', 'vendas@cofap.com.br'),
(3, 'Nakata Peças do Brasil',            '33444555000122', '41987650003', 'comercial@nakata.com.br'),
(4, 'MegaParts Importadora',             '44555666000133', '41987650004', 'sales@megaparts.com'),
(5, 'LubriMax Lubrificantes',            '55666777000144', '41987650005', 'atendimento@lubrimax.com.br'),
(6, 'Eletricar Componentes',             '66777888000155', '41987650006', 'contato@eletricar.com.br');

-- =========================
-- SELLERS (PARCEIROS)
-- =========================
INSERT INTO seller (idSeller, SocialName, TradeName, CNPJ, CPF, location, contact) VALUES
(1, 'Roda Livre Autopeças Ltda',  'Roda Livre', '11876543000190', NULL,            'Curitiba - PR', '41988880001'),
(2, 'Centro Auto Peças Ltda',     'CAP',        '22876543000171', NULL,            'Ponta Grossa - PR', '41988880002'),
(3, 'Auto Mix Comércio',          NULL,         NULL,             '01234567890',   'Telêmaco Borba - PR', '41988880003'),
(4, 'Mecânica do Zé',             NULL,         NULL,             '09876543210',   'Ortigueira - PR', '41988880004');

-- =========================
-- PEÇA x FORNECEDOR (custo/lead time)
-- =========================
INSERT INTO partSupplier (idPsSupplier, idPsPart, leadTimeDays, lastCost) VALUES
(1, 1, 2, 22.00),(1, 2, 3, 28.00),(1, 3, 4,160.00),(1, 4, 5,260.00),
(2, 5, 5,420.00),(2, 6, 6,700.00),
(6, 7, 3,520.00),
(4, 8, 7,650.00),
(6, 9, 2, 12.00),
(1,10, 4,240.00),
(4,11, 3, 30.00),
(5,12, 2, 24.00),
(1,13, 5, 95.00),
(1,14, 3, 80.00),
(1,15, 4,150.00),
(2,16, 5, 55.00),
(6,17, 6,950.00),
(4,18, 7,900.00),
(4,19, 3, 60.00),
(1,20, 3, 18.00),
(3,21, 5,180.00),
(1,22, 4,120.00),
(6,23, 3,210.00),
(6,24, 4,130.00),
(4,25, 2,  8.00),
(1,26, 5, 50.00),
(1,27, 6,250.00),
(3,28, 5, 75.00),
(6,29, 5,360.00),
(1,30, 7,280.00);

-- =========================
-- COMPATIBILIDADE PEÇA x MODELO
-- =========================
INSERT INTO partCompatibility (idPart, idModel) VALUES
-- Corolla
(1,1),(2,1),(3,1),(4,1),(10,1),(14,1),(20,1),(22,1),(23,1),(24,1),(26,1),
-- Civic
(1,3),(2,3),(3,3),(4,3),(14,3),(20,3),(22,3),(23,3),(26,3),
-- Onix
(1,7),(2,7),(15,7),(20,7),(23,7),(24,7),(29,7),(22,7),
-- Polo
(1,6),(2,6),(3,6),(20,6),(23,6),(24,6),
-- Gol
(1,5),(2,5),(3,5),(14,5),(20,5),(23,5),(24,5),(26,5),
-- Strada
(5,8),(16,8),(21,8),(28,8),
-- Hilux
(5,2),(6,2),(10,2),(17,2),(18,2),(21,2),(24,2),
-- Ranger
(5,10),(6,10),(17,10),(18,10),(21,10),(24,10),
-- Renegade
(3,12),(4,12),(21,12),(23,12),(24,12),
-- Toro
(3,9),(4,9),(21,9),(23,9),(24,9),
-- Duster
(3,11),(4,11),(21,11),(23,11),
-- HR-V
(1,4),(2,4),(3,4),(4,4),(10,4),(14,4),(20,4),(23,4);

-- =========================
-- ESTOQUE (por local)
-- =========================
-- Base: CD Curitiba para todas as peças
INSERT INTO partStorage (idPartStorage, idPart, storageLocation, quantity, minStock) VALUES
(1, 1,  'CD Curitiba', 120, 30),
(2, 2,  'CD Curitiba', 100, 25),
(3, 3,  'CD Curitiba',  40, 10),
(4, 4,  'CD Curitiba',  35,  8),
(5, 5,  'CD Curitiba',  25,  6),
(6, 6,  'CD Curitiba',  18,  4),
(7, 7,  'CD Curitiba',  22,  5),
(8, 8,  'CD Curitiba',  10,  2),
(9, 9,  'CD Curitiba', 200, 40),
(10,10, 'CD Curitiba',  28,  6),
(11,11, 'CD Curitiba',  90, 20),
(12,12, 'CD Curitiba', 180, 50),
(13,13, 'CD Curitiba',  55, 12),
(14,14, 'CD Curitiba',  70, 15),
(15,15, 'CD Curitiba',  38,  8),
(16,16, 'CD Curitiba',  60, 12),
(17,17, 'CD Curitiba',  12,  3),
(18,18, 'CD Curitiba',   8,  2),
(19,19, 'CD Curitiba',  75, 20),
(20,20, 'CD Curitiba', 160, 40),
(21,21, 'CD Curitiba',  30,  6),
(22,22, 'CD Curitiba',  48, 10),
(23,23, 'CD Curitiba',  44, 10),
(24,24, 'CD Curitiba',  52, 10),
(25,25, 'CD Curitiba', 220, 60),
(26,26, 'CD Curitiba',  66, 15),
(27,27, 'CD Curitiba',  20,  5),
(28,28, 'CD Curitiba',  58, 12),
(29,29, 'CD Curitiba',  26,  6),
(30,30, 'CD Curitiba',  22,  5);

-- Adicionais: Loja Centro e Loja Bairro para itens mais comuns
INSERT INTO partStorage (idPartStorage, idPart, storageLocation, quantity, minStock) VALUES
(31, 1, 'Loja Centro',  30, 10),
(32, 2, 'Loja Centro',  20,  8),
(33,12, 'Loja Centro',  60, 20),
(34,20, 'Loja Centro',  40, 12),
(35, 3, 'Loja Centro',  10,  3),
(36,14, 'Loja Centro',  18,  6),
(37, 9, 'Loja Centro',  80, 20),
(38,11, 'Loja Centro',  25,  8),
(39,19, 'Loja Centro',  20,  6),
(40,22, 'Loja Centro',  12,  4),
(41, 1, 'Loja Bairro',  18,  6),
(42, 2, 'Loja Bairro',  14,  5),
(43,12, 'Loja Bairro',  35, 10),
(44,20, 'Loja Bairro',  22,  6),
(45, 9, 'Loja Bairro',  40, 12);

-- =========================
-- PARTES ANUNCIADAS POR SELLERS
-- =========================
INSERT INTO partSeller (idSeller, idPart, partQuantity) VALUES
(1, 1, 50),(1, 3, 20),(1, 4, 15),(1, 7, 10),(1,10,12),(1,12,80),
(2, 2, 40),(2, 5, 10),(2, 6,  8),(2,15,12),(2,20,60),
(3, 9,100),(3,11,30),(3,19,25),(3,25,90),
(4,16,30),(4,21,14),(4,28,18),(4,18, 5);

-- =========================
-- PAGAMENTOS (métodos por cliente)
-- =========================
INSERT INTO payments (idClient, paymentMethod, limitAvailable) VALUES
(1, 'Pix',             2000.00),
(1, 'Cartão Crédito',  5000.00),
(2, 'Boleto',          3000.00),
(3, 'Cartão Crédito',  2500.00),
(3, 'Pix',             1500.00),
(4, 'Pix',             1200.00),
(5, 'Cartão Crédito',  4000.00),
(6, 'Boleto',          2000.00),
(6, 'Pix',              800.00),
(7, 'Dois cartões',    3500.00),
(8, 'Cartão Crédito',  3000.00),
(8, 'Boleto',          1500.00);

-- =========================
-- PEDIDOS
-- =========================
INSERT INTO orders (idOrder, idOrderClient, orderDate, orderStatus, orderDescription, shippingValue, paymentAtSight) VALUES
(1,  1, '2025-07-10 10:30:00', 'Confirmado',    'Compra de manutenção preventiva', 35.00, TRUE),
(2,  2, '2025-07-22 15:45:00', 'Em processamento','Itens de freio',                25.00, FALSE),
(3,  3, '2025-08-05 09:20:00', 'Confirmado',    'Suspensão dianteira',            29.00, FALSE),
(4,  4, '2025-08-21 16:05:00', 'Cancelado',     'Elétrica básica',                25.00, TRUE),
(5,  5, '2025-09-01 11:55:00', 'Confirmado',    'Transmissão e roda',             49.00, FALSE),
(6,  6, '2025-09-10 14:10:00', 'Em processamento','Revisão leve',                 25.00, TRUE),
(7,  7, '2025-09-15 17:25:00', 'Confirmado',    'Elétrica avançada',              39.00, FALSE),
(8,  8, '2025-06-28 13:40:00', 'Confirmado',    'Carroceria e acabamento',        55.00, FALSE),
(9,  1, '2025-09-20 08:50:00', 'Em processamento','Freios completos',             35.00, FALSE),
(10, 2, '2025-07-02 10:10:00', 'Confirmado',    'Sensores e correias',            25.00, TRUE),
(11, 3, '2025-08-18 12:00:00', 'Confirmado',    'Freio traseiro + dianteiro',     29.00, FALSE),
(12, 4, '2025-09-05 09:05:00', 'Em processamento','Filtros revisão',              25.00, TRUE),
(13, 5, '2025-09-11 18:15:00', 'Confirmado',    'Alternador e bomba',             49.00, FALSE),
(14, 6, '2025-08-30 19:30:00', 'Confirmado',    'Direção e cubo',                 29.00, FALSE),
(15, 8, '2025-09-12 08:00:00', 'Confirmado',    'Miudezas e óleo',                25.00, TRUE);

-- =========================
-- ITENS DO PEDIDO
-- =========================
-- Pedido 1 (João)
INSERT INTO orderItem (idOrder, idPart, quantity, unitPrice, discount) VALUES
(1, 1,  2,  35.90,  0.00),
(1, 12, 4,  39.90, 10.00);

-- Pedido 2 (Maria)
INSERT INTO orderItem (idOrder, idPart, quantity, unitPrice, discount) VALUES
(2, 3,  1, 249.90,  5.00),
(2, 20, 2,  34.90,  0.00);

-- Pedido 3 (Pedro)
INSERT INTO orderItem (idOrder, idPart, quantity, unitPrice, discount) VALUES
(3, 5,  2, 599.90,  0.00),
(3,16,  2,  89.90,  0.00);

-- Pedido 4 (Ana) - Cancelado
INSERT INTO orderItem (idOrder, idPart, quantity, unitPrice, discount) VALUES
(4, 9,  2,  29.90,  0.00),
(4,11,  1,  59.90,  0.00);

-- Pedido 5 (Lucas)
INSERT INTO orderItem (idOrder, idPart, quantity, unitPrice, discount) VALUES
(5, 6,  1, 899.90,  5.00),
(5,21, 2, 249.90,  0.00);

-- Pedido 6 (Carla)
INSERT INTO orderItem (idOrder, idPart, quantity, unitPrice, discount) VALUES
(6,14, 1, 129.90,  0.00),
(6,22, 1, 179.90,  0.00),
(6,20, 1,  34.90,  0.00);

-- Pedido 7 (Bruno)
INSERT INTO orderItem (idOrder, idPart, quantity, unitPrice, discount) VALUES
(7, 7,  1, 699.90,  0.00),
(7,23,  1, 289.90,  0.00),
(7,24,  2, 199.90,  0.00);

-- Pedido 8 (Fernanda)
INSERT INTO orderItem (idOrder, idPart, quantity, unitPrice, discount) VALUES
(8, 8,  1, 899.00,  0.00),
(8,18,  1,1199.00, 10.00);

-- Pedido 9 (João)
INSERT INTO orderItem (idOrder, idPart, quantity, unitPrice, discount) VALUES
(9, 3,  1, 249.90,  0.00),
(9, 4,  2, 389.90,  0.00);

-- Pedido 10 (Maria)
INSERT INTO orderItem (idOrder, idPart, quantity, unitPrice, discount) VALUES
(10,10, 1, 329.00,  0.00),
(10,13, 1, 149.90,  0.00);

-- Pedido 11 (Pedro)
INSERT INTO orderItem (idOrder, idPart, quantity, unitPrice, discount) VALUES
(11,15, 1, 219.90,  0.00),
(11, 3, 1, 249.90,  5.00);

-- Pedido 12 (Ana)
INSERT INTO orderItem (idOrder, idPart, quantity, unitPrice, discount) VALUES
(12, 1, 1,  35.90,  0.00),
(12, 2, 1,  49.90,  0.00),
(12,26, 1,  79.90,  0.00);

-- Pedido 13 (Lucas)
INSERT INTO orderItem (idOrder, idPart, quantity, unitPrice, discount) VALUES
(13,17, 1,1299.00, 10.00),
(13,29, 1, 499.90,  0.00);

-- Pedido 14 (Carla)
INSERT INTO orderItem (idOrder, idPart, quantity, unitPrice, discount) VALUES
(14,28, 2, 109.90,  0.00),
(14,21, 1, 249.90,  0.00);

-- Pedido 15 (Fernanda)
INSERT INTO orderItem (idOrder, idPart, quantity, unitPrice, discount) VALUES
(15,19, 1, 119.90,  0.00),
(15,25, 3,  19.90,  0.00),
(15,12, 2,  39.90,  5.00);

COMMIT;
