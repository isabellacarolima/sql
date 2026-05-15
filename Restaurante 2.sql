--- 15-05-2026 10:40:07 SQLite
--- 13-05-2026 10:45:36 SQLite
DROP TABLE IF EXISTS Clientes;
DROP TABLE IF EXISTS Restaurantes;
DROP TABLE IF EXISTS Pedidos;
DROP TABLE IF EXISTS Entregadores;
DROP TABLE IF EXISTS Formas_pagamento;

CREATE TABLE Clientes (
  id_cliente INTEGER PRIMARY KEY AUTOINCREMENT,
  nome TEXT,
  telefone INT);
  
CREATE TABLE Restaurantes (
  id_restaurante INTEGER PRIMARY KEY AUTOINCREMENT,
  nome_restaurante TEXT,
  categoria TEXT);
  
 CREATE TABLE Entregadores (
   id_entregador INTEGER PRIMARY KEY AUTOINCREMENT,
   nome_entregador TEXT,
   telefone_entregador INT,
   veiculo TEXT);
   
  CREATE TABLE Formas_pagamento (
    id_pagamento INTEGER PRIMARY KEY AUTOINCREMENT,
    tipo_pagamento TEXT );
 
CREATE TABLE Pedidos (
  id_pedido INTEGER PRIMARY KEY AUTOINCREMENT,
  id_cliente INTEGER,
  id_restaurante INTEGER,
  id_entregador INTEGER,
  id_pagamento INTEGER,
  valor_total REAL,
  data_pedido DATE,
  FOREIGN KEY (id_cliente) REFERENCES Clientes(id_clientes),
  FOREIGN KEY (id_restaurante) REFERENCES Restaurantes(id_restaurante),
  FOREIGN KEY (id_entregador) REFERENCES Entregadores(id_entregador),
  FOREIGN KEY (id_pagamento) REFERENCES Formas_pagamento(id_pagamento)
);
  
 INSERT INTO Clientes (nome, telefone) VALUES
 ('João Silva', '11999999999'),
 ('Maria Souza', '21988888888'),
 ('Carlos Lima', '31977777777');
 
 INSERT INTO Restaurantes (nome_restaurante, categoria) VALUES
 ('Burguer House', 'Hambúrgue'),
 ('Pizza Express', 'Pizza'),
 ('Comida Caseira  da Ana', 'Caseira');
 
 INSERT INTO Pedidos (id_cliente, id_restaurante, id_entregador, id_pagamento, valor_total, data_pedido) VALUES
 (1, 1, 1 , 1, 35.00, '2026-05-10'),
 (2, 2, 2, 2, 58.50, '2026-05-10'),
 (3, 3, 3, 3, 25.00, '2026-05-11');
 
 INSERT INTO Entregadores(nome_entregador, telefone_entregador, veiculo) VALUES
 ('Daniel Rodrigues', '31988888888', 'moto'),
 ('Felipe Amorim', '31977777777', 'moto'),
 ('Roberto Silva', '31955555555', 'bicicleta');
 
 INSERT INTO Formas_pagamento(tipo_pagamento) VALUES
 ('PIX'),
 ('Cartão de Débito'),
 ('Cartão de Crédito');
 
 SELECT * FROM Pedidos;
 
 
 UPDATE Clientes
 SET telefone = '31944444444'
 WHERE id_cliente = 1;
 
 SELECT * FROM Clientes;
 
 UPDATE Restaurantes
 SET nome_restaurante = 'Restaurante da Laura'
 WHERE id_restaurante = 3;
 
 SELECT * FROM Restaurantes;




