--- 11-05-2026 10:21:29 SQLite
DROP TABLE IF EXISTS Matricula;
DROP TABLE IF EXISTS Alunos;
DROP TABLE IF EXISTS Curso;

CREATE TABLE Curso (
  id_curso INT PRIMARY KEY,
  nome_curso TEXT,
  numero_dias INT);
  
CREATE TABLE Alunos (
  id_aluno INT PRIMARY KEY,
  nome VARCHAR(100) NOT NULL,
  data_nascimento DATE,
  email TEXT);
  
 CREATE TABLE Matricula (
   id_matricula INT PRIMARY KEY,
   id_curso INT,
   id_aluno INT,
   data_matricula INT,
   status BOOLEAN,
   semestre TEXT,
   FOREIGN KEY (id_aluno) REFERENCES Alunos(id_aluno),
   FOREIGN KEY (id_curso) REFERENCES Curso (id_curso)
   );
   
   INSERT INTO Alunos VALUES (1 , 'Lorena Silva', '2009-02-15', 'lorenasilva2@gmail.com');
   INSERT INTO Alunos VALUES (2 , 'Arthur Lima', '2008-05-26', 'arthur.lima@gmail.com');
   INSERT INTO Alunos VALUES (3 , 'Sophia Santana', '2009- 08-24', 'sophi.santa@gmail.com');
   INSERT INTO Alunos VALUES (4 , 'Italo Rodrigues', '2007-09-09', 'i.rodrigues3@gmail.com');
   INSERT INTO Alunos Values (5 , 'Ana Roberta', '2007-05-05', 'roberta.ana@gmail.com');
   
   INSERT INTO Curso VALUES (1 , 'Analise de Sistemas' , 60);
   INSERT INTO Curso Values (2 , 'Inglês' , 50);
   INSERT INTO Curso VALUES (3, 'Administração', 35);
   INSERT into Curso VALUES (4, 'Inglês', 50);
   INSERT INTO Curso VALUES (5, 'Administração', 50);
   
   INSERT INTO Matricula VALUES (1, 1, 1, '2026-02-02', 'TRUE', '1 Semestre');
   INSERT INTO Matricula VAlUES (2, 2, 2, '2026-02-05', 'TRUE', '1 Semestre');
   INSERT INTO Matricula VALUES (3, 3, 3, '2026-03-02', 'FALSE', '1 Semestre');
   INSERT into Matricula VALUES (4, 2, 4, '2026-02-05', 'TRUE', '1 Semestre');
   INSERT into Matricula VALUES (5, 3, 5, '2026-02-05', 'TRUE', '1 Semestre');
   
   SELECT * FROM Matricula;
   
   
  
  
  


