SET autocommit = FALSE;
 START TRANSACTION;
 INSERT INTO escola_idiomas.funcionario (nome, cpf, data_nasc, salario, 
data_pagamento)
    VALUES ("Henrique Anderle", "23412345462", "2004-05-12", 2000, "0000-00-05");
    SET @id_funcionario := (SELECT LAST_INSERT_ID());
    select @id_funcionario;
    INSERT INTO escola_idiomas.professor VALUES (@id_pessoa, 'japones');
 COMMIT;
 SET autocommit = FALSE;
 START TRANSACTION;
 SELECT * FROM escola_idiomas.cobrança;
    DELETE FROM cobrança;
    SELECT * FROM escola_idiomas.cobrança;
 ROLLBACK;
 SET autocommit = FALSE;
 START TRANSACTION;
 SELECT * FROM funcionario;
 UPDATE funcionario SET salario = salario + 50;
 SAVEPOINT salario_funcionarios;
    UPDATE funcionario SET salario = salario - 20;
 ROLLBACK TO SAVEPOINT insert_garcom;
 COMMIT;