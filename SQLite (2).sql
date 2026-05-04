DROP TABLE IF EXISTS professor;
DROP TABLE IF EXISTS disciplina;
DROP TABLE IF EXISTS professor_ministra_disciplina;
DROP TABLE IF EXISTS matricula;
DROP TABLE IF EXISTS aluno;


  CREATE TABLE professor(
  matricula_funcional VARCHAR(6) PRIMARY key,
  nome VARCHAR(60) NOT NULL,
  valor_hora_aula DECIMAL(4,2)
 );
 
 CREATE TABLE disciplina (
   codigo VARCHAR(5) PRIMARY key,
   nome VARCHAR(30) NOT NULL,
   carga_horaria_total INT
);



CREATE TABLE professor_ministra_disciplina (
  fk_matricula_funcional VARCHAR(6), 
  fk_codigo_disciplina VARCHAR(5),
PRIMARY KEY (fk_matricula_funcional, fk_codigo_disciplina),
FOREIGN KEY (fk_matricula_funcional) REFERENCES professor(matricula_funcional),
FOREIGN KEY (fk_codigo_disciplina) REFERENCES disciplina(codigo)
);
CREATE TABLE aluno (
  cpf VARCHAR(14) PRIMARY KEY,
  data_nascimento DATE,
  nome_completo VARCHAR(100),
  endereco_completo VARCHAR(150),
  genero VARCHAR(20),
  etnia VARCHAR(50)
);

CREATE TABLE matricula (
  numero_matricula INT PRIMARY KEY,
  fk_cpf VARCHAR(14),
  fk_codigo_disciplina VARCHAR(5),
  status_matricula VARCHAR(20),
  FOREIGN KEY (fk_cpf) REFERENCES aluno(cpf),
  FOREIGN KEY (fk_codigo_disciplina) REFERENCES disciplina(codigo)
);

INSERT INTO professor (matricula_funcional, nome, valor_hora_aula)
VALUES ('012548', 'Ana Maria da Silva', 38.56),
   	    ('741258', 'Luiz de Souza', 27.33),
       	    ('587996', 'Leonardo Perim de Almeida', 45.98),
    ('020248', 'Marilza Amorim', 29.18),
               ('018745', 'Ana Silva', 35.18),
    ('540098', 'Bruno Costa', 40.89),
    ('330981', 'Carla Souza', 48.10),
    ('189045', 'Jocimar Amorim', 28.97),
    ('067101', 'Amanda Perim', 38.16),
    ('789903', 'Lourdes de Assis', 31.15);
       
INSERT INTO disciplina (codigo, nome, carga_horaria_total)
VALUES ('WEB01', 'Desenvolvimento Web', 160),
	    ('WEB02', 'Desenvolvimento Web II', 140),
	    ('PJF01', 'Projeto Final I', 140),
	    ('PJF02', 'Projeto Final II', 120),
    ('PJF03', 'Projeto Final III', 120);

INSERT INTO professor_ministra_disciplina (fk_matricula_funcional, fk_codigo_disciplina)
VALUES ('012548', 'WEB01'), ('012548', 'WEB02'), ('741258', 'WEB01'),
('741258', 'PJF01'), ('020248', 'PJF02'), ('018745', 'WEB02'), 
('540098', 'PJF03'), ('330981', 'PJF01'), ('189045', 'WEB01');
 
INSERT INTO aluno VALUES
('111.111.111-11','2005-01-10','Lucas Silva','Rua das Palmeiras, 123, Centro, Vila Velha - ES, 29100-000','Masculino','Parda'),
('222.222.222-22','2006-02-15','Maria Souza','Av. Carlos Lindenberg, 456, Glória, Vila Velha - ES, 29122-030','Feminino','Branca'),
('333.333.333-33','2005-03-20','João Pedro','Rua Sete de Setembro, 789, Praia da Costa, Vila Velha - ES, 29101-310','Masculino','Preta'),
('444.444.444-44','2006-04-25','Ana Clara','Rua Itapuã, 321, Itapuã, Vila Velha - ES, 29101-500','Feminino','Parda'),
('555.555.555-55','2005-05-30','Pedro Henrique','Av. Champagnat, 654, Centro, Vila Velha - ES, 29100-011','Masculino','Branca'),
('666.666.666-66','2006-06-10','Juliana Lima','Rua Santa Tereza, 987, Coqueiral de Itaparica, Vila Velha - ES, 29102-050','Feminino','Preta'),
('777.777.777-77','2005-07-15','Carlos Eduardo','Rua Ceará, 159, Praia de Itaparica, Vila Velha - ES, 29102-280','Masculino','Parda'),
('888.888.888-88','2006-08-20','Fernanda Alves','Av. Saturnino Rangel Mauro, 753, Praia de Itaparica, Vila Velha - ES, 29102-035','Feminino','Branca'),
('999.999.999-99','2005-09-25','Bruno Costa','Rua Bahia, 852, Ibes, Vila Velha - ES, 29108-240','Masculino','Preta'),
('000.000.000-00','2006-10-30','Patricia Rocha','Rua Antônio Ataíde, 963, Centro, Vila Velha - ES, 29100-290','Feminino','Parda');

INSERT INTO matricula VALUES
(1,'111.111.111-11','WEB01','Ativa'),
(2,'222.222.222-22','WEB02','Ativa'),
(3,'333.333.333-33','PJF01','Trancada'),
(4,'444.444.444-44','PJF02','Ativa'),
(5,'555.555.555-55','PJF03','Ativa'),
(6,'666.666.666-66','WEB01','Ativa'),
(7,'777.777.777-77','WEB02','Cancelada'),
(8,'888.888.888-88','PJF01','Ativa'),
(9,'999.999.999-99','PJF02','Ativa'),
(10,'000.000.000-00','PJF03','Ativa');

UPDATE professor
SET valor_hora_aula = valor_hora_aula * 1.15
WHERE valor_hora_aula < 35.00;

UPDATE professor
SET valor_hora_aula = valor_hora_aula * 1.10;

UPDATE matricula
SET status_matricula = 'Em análise';




