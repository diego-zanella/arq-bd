CREATE TABLE escola_idiomas.alunos (
  id_aluno INT NOT NULL AUTO_INCREMENT,
  nome VARCHAR(45) NOT NULL,
  curso VARCHAR(45) NULL,
  endereço VARCHAR(45) NULL,
  PRIMARY KEY (id_aluno));


CREATE TABLE escola_idiomas.cobrança (
  id_cobrança INT NOT NULL AUTO_INCREMENT,
  valor DOUBLE NOT NULL,
  id_funcionario INT NOT NULL,
  PRIMARY KEY (id_cobrança),
    FOREIGN KEY (id_funcionario)
    REFERENCES escola_idiomas.servicos_gerais (id_funcionario));


CREATE TABLE escola_idiomas.contrato (
  id_contrato INT NOT NULL,
  data VARCHAR(45) NULL,
  id_niveis INT NOT NULL,
  id_aluno INT NOT NULL,
  id_cobrança INT NOT NULL,
  PRIMARY KEY (id_contrato),
    FOREIGN KEY (id_niveis)
    REFERENCES escola_idiomas.niveis (id_niveis),
    FOREIGN KEY (id_aluno)
    REFERENCES escola_idiomas.alunos (id_aluno),
    FOREIGN KEY (id_cobrança)
    REFERENCES escola_idiomas.cobrança (id_cobrança));


CREATE TABLE escola_idiomas.forma_pagamento (
  id_forma_pagamento INT NOT NULL AUTO_INCREMENT,
  nome VARCHAR(45) NOT NULL,
  PRIMARY KEY (id_forma_pagamento));


CREATE TABLE escola_idiomas.funcionario (
  id_funcionario INT NOT NULL AUTO_INCREMENT,
  nome VARCHAR(45) NOT NULL,
  cpf VARCHAR(11) NOT NULL,
  data_nasc DATE NOT NULL,
  salario DOUBLE NOT NULL,
  data_pagamento DATE NULL,
  PRIMARY KEY (id_funcionario),
  UNIQUE (cpf));


CREATE TABLE escola_idiomas.idiomas (
  id_idioma INT NOT NULL AUTO_INCREMENT,
  nome VARCHAR(45) NOT NULL,
  PRIMARY KEY (id_idioma));


CREATE TABLE escola_idiomas.niveis (
  id_niveis INT NOT NULL AUTO_INCREMENT,
  nome VARCHAR(45) NOT NULL,
  PRIMARY KEY (id_niveis));


CREATE TABLE escola_idiomas.professor (
  especializacao VARCHAR(45) NOT NULL,
  idioma VARCHAR(45) NOT NULL,
  id_funcionario INT NOT NULL,
  PRIMARY KEY (id_funcionario),
    FOREIGN KEY (id_funcionario)
    REFERENCES escola_idiomas.funcionario (id_funcionario));


CREATE TABLE escola_idiomas.servicos_gerais (
  cargo VARCHAR(45) NOT NULL,
  id_funcionario INT NOT NULL,
  PRIMARY KEY (id_funcionario),
    FOREIGN KEY (id_funcionario)
    REFERENCES escola_idiomas.funcionario (id_funcionario));


CREATE TABLE escola_idiomas.turma (
  id_turma INT NOT NULL AUTO_INCREMENT,
  turno VARCHAR(45) NOT NULL,
  id_niveis INT NOT NULL,
  id_funcionario INT NOT NULL,
  PRIMARY KEY (id_turma),
    FOREIGN KEY (id_niveis)
    REFERENCES escola_idiomas.niveis (id_niveis),
    FOREIGN KEY (id_funcionario)
    REFERENCES escola_idiomas.professor (id_funcionario));


CREATE TABLE escola_idiomas.vinc_formapag_cobrança (
  id_cobrança INT NOT NULL,
  id_forma_pagamento INT NOT NULL,
  PRIMARY KEY (id_forma_pagamento, id_cobrança),
    FOREIGN KEY (id_cobrança)
    REFERENCES escola_idiomas.cobrança (id_cobrança),
    FOREIGN KEY (id_forma_pagamento)
    REFERENCES escola_idiomas.forma_pagamento (id_forma_pagamento));


CREATE TABLE escola_idiomas.vinc_idioma_nivel (
  id_idioma INT NOT NULL,
  id_niveis INT NOT NULL,
  PRIMARY KEY (id_idioma, id_niveis),
    FOREIGN KEY (id_idioma)
    REFERENCES escola_idiomas.idiomas (id_idioma),
    FOREIGN KEY (id_niveis)
    REFERENCES escola_idiomas.niveis (id_niveis));


CREATE TABLE escola_idiomas.vinc_idioma_professor (
  id_funcionario INT NOT NULL,
  id_idioma INT NOT NULL,
  PRIMARY KEY (id_funcionario, id_idioma),
    FOREIGN KEY (id_funcionario)
    REFERENCES escola_idiomas.professor (id_funcionario),
    FOREIGN KEY (id_idioma)
    REFERENCES escola_idiomas.idiomas (id_idioma));


CREATE TABLE escola_idiomas.vinc_turma_aluno (
  id_aluno INT NOT NULL,
  id_turma INT NOT NULL,
  PRIMARY KEY (id_turma, id_aluno),
    FOREIGN KEY (id_aluno)
    REFERENCES escola_idiomas.alunos (id_aluno),
    FOREIGN KEY (id_turma)
    REFERENCES escola_idiomas.turma (id_turma));
    
    
INSERT INTO escola_idiomas.alunos (nome, curso, endereço)
VALUES ('Gustavo Melo Costa', 'ingles', 'Rua Maravilha, 1383');
INSERT INTO escola_idiomas.alunos (nome, curso, endereço)
VALUES ('Paulo Cunha Silva', 'espanhol', 'Rua O, 427');
INSERT INTO escola_idiomas.alunos (nome, curso, endereço)
VALUES ('Matilde Pereira Barros', 'ingles', 'Rua Maravilha, 1383');
INSERT INTO escola_idiomas.alunos (nome, curso, endereço)
VALUES ('Gustavo Melo Costa', 'ingles', 'Rua Maravilha, 1383');


INSERT INTO escola_idiomas.cobrança (id_cobrança, valor, id_funcionario)
VALUES ('1', '800', '1');
INSERT INTO escola_idiomas.cobrança (id_cobrança, valor, id_funcionario)
VALUES ('2', '1200', '2');
INSERT INTO escola_idiomas.cobrança (id_cobrança, valor, id_funcionario)
VALUES ('3', '1350', '3');
INSERT INTO escola_idiomas.cobrança (id_cobrança, valor, id_funcionario)
VALUES ('4', '1200', '4');

INSERT INTO escola_idiomas.forma_pagamento (id_forma_pagamento, nome)
VALUES ('1', 'credito');
INSERT INTO escola_idiomas.forma_pagamento (id_forma_pagamento, nome)
VALUES ('2', 'debito');
INSERT INTO escola_idiomas.forma_pagamento (id_forma_pagamento, nome)
VALUES ('3', 'credito');
INSERT INTO escola_idiomas.forma_pagamento (id_forma_pagamento, nome)
VALUES ('4', 'credito');

INSERT INTO escola_idiomas.funcionario (id_funcionario, nome, cpf)
VALUES ('1', 'Otávio Dias Araujo', '23834712833');
INSERT INTO escola_idiomas.funcionario (id_funcionario, nome, cpf)
VALUES ('2', 'Rafaela Silva Costa', '40278730256');
INSERT INTO escola_idiomas.funcionario (id_funcionario, nome, cpf)
VALUES ('3', 'Bruno Alves Rocha', '79691689650');
INSERT INTO escola_idiomas.funcionario (id_funcionario, nome, cpf)
VALUES ('4', 'Vinicius Azevedo Goncalves', '28332171962');

INSERT INTO escola_idiomas.funcionario (id_idioma, nome)
VALUES ('1', 'ingles');
INSERT INTO escola_idiomas.funcionario (id_idioma, nome)
VALUES ('2', 'espanhol');

INSERT INTO escola_idiomas.funcionario (id_niveis, nome)
VALUES ('1', 'iniciante');
INSERT INTO escola_idiomas.funcionario (id_niveis, nome)
VALUES ('2', 'intermediario');

INSERT INTO escola_idiomas.professor (id_funcionario, idioma)
VALUES ('1', 'ingles');
INSERT INTO escola_idiomas.professor (id_funcionario, idioma)
VALUES ('1', 'ingles');

INSERT INTO escola_idiomas.servicos_gerais (id_funcionario, cargo)
VALUES ('1', 'diretor');
INSERT INTO escola_idiomas.servicos_gerais (id_funcionario, cargo)
VALUES ('2', 'segurança');

INSERT INTO escola_idiomas.turma (id_turma, turno)
VALUES ('1', 'manha');
INSERT INTO escola_idiomas.turma (id_turma, turno)
VALUES ('2', 'tarde');



