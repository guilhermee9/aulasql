-- =====================================================================
-- BANCO: autopecas_db
-- Segmento: Varejo/Atacado de Autopeças
-- Compatível: MySQL 8+
-- =====================================================================

-- (Opcional) Defina o schema
-- CREATE DATABASE IF NOT EXISTS autopecas_db CHARACTER SET utf8mb4 COLLATE utf8mb4_0900_ai_ci;
-- USE autopecas_db;

-- =========================
-- CLIENTES
-- =========================
CREATE TABLE clients (
    idClient INT AUTO_INCREMENT PRIMARY KEY,
    Fname VARCHAR(30),
    Minit CHAR(3),
    Lname VARCHAR(60),
    CPF CHAR(11) NOT NULL,
    Email VARCHAR(120),
    Phone CHAR(11),
    Address VARCHAR(255),
    CONSTRAINT unique_cpf_client UNIQUE (CPF)
) ENGINE=InnoDB;

ALTER TABLE clients AUTO_INCREMENT = 1;

-- =========================
-- VEÍCULOS (modelos genéricos)
-- =========================
CREATE TABLE vehicleModel (
    idModel INT AUTO_INCREMENT PRIMARY KEY,
    make VARCHAR(60) NOT NULL,                -- montadora (ex.: Toyota)
    model VARCHAR(80) NOT NULL,               -- modelo (ex.: Corolla)
    yearStart SMALLINT NOT NULL,              -- ano inicial
    yearEnd SMALLINT,                         -- ano final (NULL = atual)
    engine VARCHAR(60)                        -- motor/motorização
) ENGINE=InnoDB;

ALTER TABLE vehicleModel AUTO_INCREMENT = 1;

-- =========================
-- PEÇAS (produtos)
-- =========================
CREATE TABLE part (
    idPart INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(120) NOT NULL,
    brand VARCHAR(60) NOT NULL,
    category ENUM('Motor','Transmissão','Freios','Suspensão','Elétrica','Carroceria','Acessórios','Lubrificantes') NOT NULL,
    oemCode VARCHAR(40),                      -- código OEM/fabricante
    unitPrice DECIMAL(10,2) NOT NULL DEFAULT 0.00,  -- preço de venda
    costUnit DECIMAL(10,2) NOT NULL DEFAULT 0.00,   -- custo médio
    weightKg DECIMAL(8,3),
    warrantyMonths INT DEFAULT 0,
    CONSTRAINT unique_oem_part UNIQUE (oemCode)
) ENGINE=InnoDB;

ALTER TABLE part AUTO_INCREMENT = 1;

-- =========================
-- ESTOQUE
-- =========================
CREATE TABLE partStorage (
    idPartStorage INT AUTO_INCREMENT PRIMARY KEY,
    idPart INT NOT NULL,
    storageLocation VARCHAR(255),  -- Ex.: "CD Curitiba", "Loja Centro"
    quantity INT NOT NULL DEFAULT 0,
    minStock INT NOT NULL DEFAULT 0,
    CONSTRAINT fk_partstorage_part FOREIGN KEY (idPart) REFERENCES part(idPart)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

ALTER TABLE partStorage AUTO_INCREMENT = 1;

-- =========================
-- FORNECEDORES
-- =========================
CREATE TABLE supplier (
    idSupplier INT AUTO_INCREMENT PRIMARY KEY,
    SocialName VARCHAR(255) NOT NULL,
    CNPJ CHAR(14) NOT NULL,
    contact CHAR(11) NOT NULL,
    Email VARCHAR(120),
    CONSTRAINT unique_supplier_cnpj UNIQUE (CNPJ)
) ENGINE=InnoDB;

ALTER TABLE supplier AUTO_INCREMENT = 1;

-- =========================
-- PARCEIROS/LOJISTAS (opcional, como "seller" do marketplace)
-- =========================
CREATE TABLE seller (
    idSeller INT AUTO_INCREMENT PRIMARY KEY,
    SocialName VARCHAR(255) NOT NULL,
    TradeName VARCHAR(255),
    CNPJ CHAR(14),
    CPF CHAR(11),
    location VARCHAR(255),
    contact CHAR(11) NOT NULL,
    CONSTRAINT unique_cnpj_seller UNIQUE (CNPJ),
    CONSTRAINT unique_cpf_seller UNIQUE (CPF)
) ENGINE=InnoDB;

ALTER TABLE seller AUTO_INCREMENT = 1;

-- =========================
-- PEÇA por SELLER (estoque/quantidade anunciada por parceiro)
-- =========================
CREATE TABLE partSeller (
    idSeller INT,
    idPart INT,
    partQuantity INT DEFAULT 1,
    PRIMARY KEY (idSeller, idPart),
    CONSTRAINT fk_partseller_seller FOREIGN KEY (idSeller) REFERENCES seller(idSeller)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_partseller_part FOREIGN KEY (idPart) REFERENCES part(idPart)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

-- =========================
-- PAGAMENTOS DO CLIENTE (métodos e limites)
-- =========================
CREATE TABLE payments (
    idClient INT,
    paymentMethod ENUM('Boleto','Cartão Crédito','Pix','Dois cartões'),
    limitAvailable DECIMAL(12,2),
    PRIMARY KEY (idClient, paymentMethod),
    CONSTRAINT fk_payments_client FOREIGN KEY (idClient) REFERENCES clients(idClient)
        ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB;

-- =========================
-- PEDIDOS
-- =========================
CREATE TABLE orders (
    idOrder INT AUTO_INCREMENT PRIMARY KEY,
    idOrderClient INT NOT NULL,
    orderDate DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    orderStatus ENUM('Cancelado','Confirmado','Em processamento') DEFAULT 'Em processamento',
    orderDescription VARCHAR(255),
    shippingValue DECIMAL(10,2) DEFAULT 25.00,
    paymentAtSight BOOLEAN DEFAULT FALSE, -- à vista
    CONSTRAINT fk_orders_client FOREIGN KEY (idOrderClient) REFERENCES clients(idClient)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

ALTER TABLE orders AUTO_INCREMENT = 1;

-- =========================
-- ITENS DO PEDIDO
-- =========================
CREATE TABLE orderItem (
    idOrder INT,
    idPart INT,
    quantity INT NOT NULL DEFAULT 1,
    unitPrice DECIMAL(10,2) NOT NULL, -- preço vendido (pode diferir do unitPrice atual)
    discount DECIMAL(5,2) NOT NULL DEFAULT 0.00, -- % desconto (0 a 100, ex.: 5.00 = 5%)
    PRIMARY KEY (idOrder, idPart),
    CONSTRAINT fk_orderitem_order FOREIGN KEY (idOrder) REFERENCES orders(idOrder)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_orderitem_part FOREIGN KEY (idPart) REFERENCES part(idPart)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;

-- =========================
-- COMPATIBILIDADE PEÇA x MODELO VEICULAR (N:N)
-- =========================
CREATE TABLE partCompatibility (
    idPart INT,
    idModel INT,
    PRIMARY KEY (idPart, idModel),
    CONSTRAINT fk_partcompat_part FOREIGN KEY (idPart) REFERENCES part(idPart)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_partcompat_model FOREIGN KEY (idModel) REFERENCES vehicleModel(idModel)
        ON UPDATE CASCADE ON DELETE CASCADE
) ENGINE=InnoDB;

-- =========================
-- PEÇA x FORNECEDOR (N:N) com informações de lead time e custo
-- =========================
CREATE TABLE partSupplier (
    idPsSupplier INT,
    idPsPart INT,
    leadTimeDays INT NOT NULL DEFAULT 3,       -- prazo médio de entrega
    lastCost DECIMAL(10,2) NOT NULL DEFAULT 0, -- custo mais recente
    PRIMARY KEY (idPsSupplier, idPsPart),
    CONSTRAINT fk_partsupplier_supplier FOREIGN KEY (idPsSupplier) REFERENCES supplier(idSupplier)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    CONSTRAINT fk_partsupplier_part FOREIGN KEY (idPsPart) REFERENCES part(idPart)
        ON UPDATE CASCADE ON DELETE RESTRICT
) ENGINE=InnoDB;
