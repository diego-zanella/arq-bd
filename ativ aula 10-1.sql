/* exercicio 1 */
 select garcom.id, pessoa.nome, pessoa.data_nasc, funcionario.telefone, 
funcionario.email, garcom.valor_hora
 from pessoa
 inner join funcionario on funcionario.id = pessoa.id
 inner join garcom on garcom.id = funcionario.id;
 /* exercicio 2 */
 select produto.*, count(registro.id_produto) as "quantidade de registros",
 registro.quantidade as "quantidade de vendas",
 sum(registro.quantidade*registro.valor_produto) as "valor total"
 from registro
 inner join produto on produto.id = registro.id_produto group by produto.id;
 /* exercicio 3 */
 select pessoa.id, pessoa.nome, cliente.data_criacao, 
count(cliente.id) as "id_comanda", 
comanda.data_criacao as "data de criacao comanda"
 from pessoa
 inner join cliente ON cliente.id = pessoa.id
 INNER JOIN comanda ON comanda.id_cliente = cliente.id 
group by pessoa.id;
 /* exercicio 4 */
 select produto.id, produto.nome
 from registro
 right join produto on produto.id = registro.id_produto WHERE registro.id_produto IS
 NULL;
 /* exercicio 5 */
 select pessoa.*, 
sum(comanda.valor) as "valor total", 
sum(comanda.qtds_produtos) as "quantidade de produtos"
 from pessoa
 inner join cliente on cliente.id = pessoa.id
 inner join comanda on cliente.id = comanda.id_cliente
 group by pessoa.id;