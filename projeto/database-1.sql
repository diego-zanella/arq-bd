create database escola_idiomas;
 CREATE TABLE escola_idiomas.alunos (
  id_aluno INT NOT NULL AUTO_INCREMENT,
  nome VARCHAR(45) NOT NULL,
  curso VARCHAR(45),
  nivel int,
  endereço VARCHAR(45) ,
  estado varchar(45),
  PRIMARY KEY (id_aluno));
  CREATE TABLE escola_idiomas.forma_pagamento (
  id_forma_pagamento INT NOT NULL AUTO_INCREMENT,
  nome VARCHAR(45),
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
  id_funcionario INT NOT NULL,
  idioma VARCHAR(45) NOT NULL,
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
    CREATE TABLE escola_idiomas.cobrança (
  id_cobrança INT NOT NULL AUTO_INCREMENT,
  valor DOUBLE,
  id_funcionario INT,
  PRIMARY KEY (id_cobrança),
    FOREIGN KEY (id_funcionario)
    REFERENCES escola_idiomas.servicos_gerais (id_funcionario),
    id_aluno int, FOREIGN KEY (id_aluno)
    references escola_idiomas.alunos(id_aluno));
    CREATE TABLE escola_idiomas.vinc_formapag_cobrança (
  id_cobrança INT NOT NULL,
  id_forma_pagamento INT NOT NULL,
  PRIMARY KEY (id_forma_pagamento, id_cobrança),
    FOREIGN KEY (id_cobrança)
    REFERENCES escola_idiomas.cobrança (id_cobrança),
    FOREIGN KEY (id_forma_pagamento)
    REFERENCES escola_idiomas.forma_pagamento (id_forma_pagamento));
 CREATE TABLE escola_idiomas.contrato (
  id_contrato INT NOT NULL,
  data VARCHAR(45),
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