--- 13-05-2026 10:45:36 SQLite
DROP TABLE IF EXISTS Clientes;
DROP TABLE IF EXISTS Restaurantes;
DROP TABLE IF EXISTS Pedidos;

CREATE TABLE Clientes (
  id_cliente INTEGER PRIMARY KEY AUTOINCREMENT,
  nome TEXT,
  telefone TEXT);
  
CREATE TABLE Restaurantes (
  id_restaurante INTEGER PRIMARY KEY AUTOINCREMENT,
  nome_restaurante TEXT,
  categoria TEXT);
 
CREATE TABLE Pedidos (
  id_pedido INTEGER PRIMARY KEY AUTOINCREMENT,
  id_cliente INTEGER,
  id_restaurante INTEGER,
  valor_total REAL,
  data_pedido DATE,
  FOREIGN KEY (id_cliente) REFERENCES Clientes(id_clientes),
  FOREIGN KEY (id_restaurante) REFERENCES Restaurantes(id_restaurante));
  
 INSERT INTO Clientes (nome, telefone) VALUES
 ('João Silva', '11999999999'),
 ('Maria Souza', '21988888888'),
 ('Carlos Lima', '31977777777');
 
 INSERT INTO Restaurantes (nome_restaurante, categoria) VALUES
 ('Burguer House', 'Hambúrgue'),
 ('Pizza Express', 'Pizza'),
 ('Comida Caseira  da Ana', 'Caseira');
 
 INSERT INTO Pedidos (id_cliente, id_restaurante, valor_total, data_pedido) VALUES
 (1, 1, 35.00, '2026-05-10'),
 (2, 2, 58.50, '2026-05-10'),
 (3, 3, 25.00, '2026-05-11');
 
 SELECT * FROM Pedidos


