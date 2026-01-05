/*Entrega 3 Projeto*/
 #1- Apresentar os dados dos professores
 select p.id_funcionario, f.nome, f.cpf, f.data_nasc, f.salario, f.data_pagamento
 from funcionario as f
 inner join professor as p on f.id_funcionario = p.id_funcionario;
 #2- Apresentar dados dos demais funcionarios
 select s.id_funcionario, s. cargo, f.nome, f.cpf, f.data_nasc, f.salario, 
f.data_pagamento
 from funcionario as f
 inner join servicos_gerais as s on s.id_funcionario = f.id_funcionario
 order by f.nome;
 #3- Quais níveis de idioma a escola oferece
 select * from niveis;
 #4- Quais idiomas a escola oferece
 select * from idiomas;
 #5- Quantidade de cobranças feitas
 select funcionario.id_funcionario,
 sum(cobrança.valor) as "valor total cobrado",
 count(cobrança.id_cobrança)as "quantidade de cobranças por funcionario"
 from cobrança
 inner join funcionario on funcionario.id_funcionario = cobrança.id_funcionario
 group by id_funcionario;
 #6- Quantidade de alunos por idioma
 select count(alunos.id_aluno) as "quantidade de alunos",
 alunos.curso
 from alunos group by curso;
 #7- Quantidade de professores por idioma
 select p.idioma,
 count(p.id_funcionario) as "professores por idioma"
 from professor as p
 group by p.idioma;
 #8- Dados dos alunos matrículados
 select * from alunos where estado = 'matriculado';
 #9- Contratos realizados ordenado pela data 
select * from contrato order by data asc;
 #10- Turmas que dão aula de inglês
 select t.id_turma, t.turno, t.id_niveis, t.id_funcionario, p.idioma 
from turma as t
 inner join professor as p on t.id_funcionario = p.id_funcionario and p.idioma = 
'ingles'
 group by id_funcionario;
 #11- Turmas que dão aula de espanhol
 select t.id_turma, t.turno, t.id_niveis, t.id_funcionario, p.idioma 
from turma as t
 inner join professor as p on t.id_funcionario = p.id_funcionario and p.idioma = 
'espanhol'
 group by id_funcionario;
 #12- Dados de todos os funcionários
 select * from funcionario order by data_nasc;
 #13- Funcionários que o nome começa com a letra B
 select f.* from funcionario as f
 where nome like 'B%';
 #14- Cobranças acima de 500 reais
 select * from cobrança where valor > 500;
 #15- Alunos que estão no nível intermediário
 select * from alunos where nivel = 2 and estado = 'matriculado';
 #16- Contagem de pagamentos por credito/débito
 select count(id_forma_pagamento) as "Contagem de pagamentos", 
nome from forma_pagamento
group by nome;
 #17- Idade dos funcionarios
 SELECT YEAR(FROM_DAYS(TO_DAYS(NOW())-TO_DAYS(f.data_nasc))) AS idade
 FROM funcionario AS f;
 #18- Quantos funcionarios trabalham na secretaria
 select s.cargo,
 count(s.id_funcionario) as "quantidade de funcionarios"
 from funcionario as f
 inner join servicos_gerais as s on f.id_funcionario = s.id_funcionario and cargo = 
'secretaria'
 group by cargo;
 #19- Alunos que o nome possuam o sobrenome Melo
 select a.* from alunos as a
 where nome like '%Melo%';
 #20- Cobranças ligadas a alunos
 select * from cobrança where id_aluno is not null;