CREATE DATABASE IF NOT EXISTS ecommerce; 
USE ecommerce;

CREATE TABLE clients(
	idClient int auto_increment primary key,
	Fname varchar(10),
	Minit char(3),
	Lname varchar(20),
	CPF char(11) not null,
	Address VARCHAR(255),
	CONSTRAINT unique_cpf_client UNIQUE (CPF)
);

alter table clients auto_increment=1;

CREATE TABLE product (
   	idProduct INT PRIMARY KEY auto_increment,
    	classification_kids bool default false,
   	category enum('Eletrônico','Vestimenta','Brinquedos','Alimentos','Móveis') not null,
    	avaliacao float default 0,
	size varchar(10)
);

alter table product auto_increment=1;


create table payments(
	idClient int,
	idPayments enum('Boleto','Cartão','Dois cartões'),
	limitAvaliable float,
	PRIMARY KEY (idClient, idPayments)
);

CREATE TABLE orders (
    idOrder INT AUTO_INCREMENT PRIMARY KEY,
    idOrderClient INT,
    orderStatus ENUM('Cancelado', 'Confirmado', 'Em processamento') DEFAULT 'Em processamento',
    orderDescription VARCHAR(255),
    sendValue FLOAT DEFAULT 10,
    paymentCash BOOLEAN DEFAULT FALSE,
    CONSTRAINT fk_orders_client FOREIGN KEY (idOrderClient) REFERENCES clients(idClient)
	on update cascade
);

alter table orders auto_increment=1;

CREATE TABLE productStorage (
    idProdStorage INT AUTO_INCREMENT PRIMARY KEY,
    storageLocation VARCHAR(255),
    quantity INT DEFAULT 0
);

alter table productStorage auto_increment=1;

CREATE TABLE supplier (
    idSupplier INT AUTO_INCREMENT PRIMARY KEY,
    SocialName VARCHAR(255) NOT NULL,
    CNPJ CHAR(15) NOT NULL,
    contact CHAR(11) NOT NULL,
    CONSTRAINT unique_supplier UNIQUE (CNPJ)
);

alter table supplier auto_increment=1;

CREATE TABLE seller (
    idSeller INT AUTO_INCREMENT PRIMARY KEY,
    SocialName VARCHAR(255) NOT NULL,
    AbstName VARCHAR(255),
    CNPJ CHAR(15),
    CPF CHAR(11),
    location VARCHAR(255),
    contact CHAR(11) NOT NULL,
    CONSTRAINT unique_cnpj_seller UNIQUE (CNPJ),
    CONSTRAINT unique_cpf_seller UNIQUE (CPF)
);

alter table seller auto_increment=1;

CREATE TABLE productSeller (
    idSeller INT,
    idProduct INT,
    prodQuantity INT DEFAULT 1,
    PRIMARY KEY (idSeller, idProduct),
    CONSTRAINT fk_product_seller FOREIGN KEY (idSeller) REFERENCES seller(idSeller),
    CONSTRAINT fk_product_product FOREIGN KEY (idProduct) REFERENCES product(idProduct)
);




CREATE TABLE productOrder (
    idProduct INT,
    idOrder INT,
    poQuantity INT DEFAULT 1,
    poStatus ENUM('Disponível', 'Sem estoque') DEFAULT 'Disponível',
    PRIMARY KEY (idProduct, idOrder),
    CONSTRAINT fk_productorder_product FOREIGN KEY (idProduct) REFERENCES product(idProduct),
    CONSTRAINT fk_productorder_order FOREIGN KEY (idOrder) REFERENCES orders(idOrder)
);


CREATE TABLE storageLocation (
    	idLProduct INT,
    	idLStorage INT,
   	location VARCHAR(255) NOT NULL,
	PRIMARY KEY (idLProduct, idLStorage),
	CONSTRAINT fk_storage_location_product FOREIGN KEY (idLProduct) REFERENCES product(idProduct),
	CONSTRAINT fk_storage_location_storage FOREIGN KEY (idLStorage) REFERENCES productStorage(idProdStorage)


);

CREATE TABLE productSupplier(
	idPsSupplier int,
	idPsProduct int,
	quantity int not null,
	primary key (idPsSupplier, idPsProduct),
	constraint fk_product_supplier_supplier foreign key (idPsSupplier) references supplier (idSupplier),
	constraint fk_product_supplier_product foreign key (idPsProduct) references product(idProduct)

);