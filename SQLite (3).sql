DROP TABLE IF EXISTS cliente;
DROP TABLE IF EXISTS endereco;
DROP TABLE IF EXISTS Compra;
DROP TABLE IF EXISTS produto;

 CREATE TABLE cliente (
 cpf VARCHAR(11) PRIMARY KEY,
 nome VARCHAR(100) NOT NULL,
 rg VARCHAR(20),
 fk_codigo_endereco VARCHAR(10),
 data_nascimento DATE,
 FOREIGN KEY (fk_codigo_endereco) REFERENCES endereco(cep)
    );
CREATE TABLE endereco (
 cep VARCHAR(10) PRIMARY KEY,
   rua VARCHAR(100),
   numero INT,
   cidade VARCHAR(50),
    bairro VARCHAR(50),
    estado VARCHAR(2)
);

CREATE TABLE Compra (
fk_cpf_cliente VARCHAR(11),
    fk_codigo_produto INT,
    data_hora_compra DATETIME,
    valor_total_compra DECIMAL
    );
    
    CREATE TABLE produto (
    codigo INT PRIMARY KEY,
	nome_produto VARCHAR(100),
    descricao    TEXT,
    quantidade INT,
    preco_unitario DECIMAL(10,2)
    
    );
    INSERT INTO endereco VALUES
    ('29100-000','Rua A',10,'Vila Velha','Centro','ES'),
    ('29120-111',' Rua B',15, 'Vila velha', 'Gloria', 'ES '),
    ('29810-120',' Rua C',20, 'Vila velha', 'Jaburuna', 'ES '),
    ('29720-200',' Rua D',30, 'Vila velha', 'Itaparica', 'ES '),
    ('29104-000','Rua E',50,'Vitória','Jardim Camburi','ES'),
    ('29105-000','Rua F',60,'Vitória','Centro','ES'),
    ('29106-000','Rua G',70,'Cariacica','Campo Grande','ES'),
    ('29107-000','Rua H',80,'Cariacica','Itaciba','ES'),
    ('29108-000','Rua I',90,'Serra','Feu Rosa','ES'),
    ('29109-000','Rua J',100,'Vila Velha','Itapoa','ES');
    
    INSERT INTO Cliente values 
    ('11111111111','Eduardo','123456','29100-000','2006-05-10'),
    ('22222222222','Joao ' , '789101', '29102-221', ' 1986-02-12'),
    ('33333333333',' Varchar', ' 200300',' 29128-325', ' 2000-05-11'),
    ('44444444444','Chaves','456789','29103-000','2003-09-25'),
    ('55555555555','Aristoles','567890','29104-000','2002-12-01'),
    ('66666666666','Lucas','678901','29105-000','2001-11-11'),
    ('77777777777','Fernanda','789012','29106-000','2000-06-30'),
    ('88888888888','Pedro','890123','29107-000','1999-08-18'),
    ('99999999999','Juliana','901234','29108-000','1998-02-22'),
    ('10101010101','Bruno','012345','29109-000','1997-04-05');
    
 INSERT INTO produto VALUES
(1,'Celular','Smartphone',50,5000.00),
(2,'Notebook','Laptop',30,3500.00),
(3,'Mouse','Mouse gamer',100,800.00),
(4,'Teclado','Teclado mecânico',70,1000.00),
(5,'Monitor','Monitor 24"',40,2000.00),
(6,'Fone','Fone de ouvido',60,300.00),
(7,'Carregador','Carregador rápido',80,120.00),
(8,'Cabo USB','Cabo tipo C',150,100.00),
(9,'HD','HD 1TB',20,3000.00),
(10,'SSD','SSD 480GB',25,350.00),
(11,'Webcam','Full HD',15,250.00),
(12,'Microfone','Condensador',10,500.00),
(13,'Mesa','Mesa gamer',5,700.00),
(14,'Cadeira','Cadeira gamer',8,1200.00),
(15,'Controle','Controle PS4',12,300.00),
(16,'TV','Smart TV',7,2500.00),
(17,'Tablet','Tablet Android',14,900.00),
(18,'Impressora','Multifuncional',9,600.00),
(19,'Roteador','Wi-Fi 6',18,350.00),
(20,'Placa de Vídeo','GPU',6,3000.00);

INSERT INTO compra VALUES
('11111111111',1,'2026-04-01 10:00:00',1200.00),
('22222222222',2,'2026-04-01 11:00:00',3500.00),
('33333333333',3,'2026-04-02 12:00:00',80.00),
('44444444444',4,'2026-04-02 13:00:00',200.00),
('55555555555',5,'2026-04-03 14:00:00',900.00),
('66666666666',6,'2026-04-03 15:00:00',150.00),
('77777777777',7,'2026-04-04 16:00:00',60.00),
('88888888888',8,'2026-04-04 17:00:00',25.00),
('99999999999',9,'2026-04-05 18:00:00',400.00),
('10101010101',10,'2026-04-05 19:00:00',350.00),
('11111111111',11,'2026-04-06 10:00:00',250.00),
('22222222222',12,'2026-04-06 11:00:00',500.00),
('33333333333',13,'2026-04-07 12:00:00',700.00),
('44444444444',14,'2026-04-07 13:00:00',1200.00),
('55555555555',15,'2026-04-08 14:00:00',300.00),
('66666666666',16,'2026-04-08 15:00:00',2500.00),
('77777777777',17,'2026-04-09 16:00:00',900.00),
('88888888888',18,'2026-04-09 17:00:00',600.00),
('99999999999',19,'2026-04-10 18:00:00',350.00),
('10101010101',20,'2026-04-10 19:00:00',3000.00);

ALTER TABLE endereco RENAME COLUMN rua TO logradouro;
ALTER TABLE produto RENAME COLUMN nome_produto TO nome;
ALTER TABLE produto RENAME COLUMN descricao TO descricao_curta;
ALTER TABLE compra RENAME COLUMN valor_total_compra TO valor_total;

UPDATE compra
SET valor_total = valor_total * 0.9
WHERE valor_total > 199;


UPDATE produto
SET preco_unitario = preco_unitario * 1.05;

