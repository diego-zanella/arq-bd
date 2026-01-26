Projeto de Arquitetura de Banco de Dados - Escola de Idiomas

Este repositório contém o desenvolvimento completo de um sistema de base de dados para a gestão de uma escola de idiomas, abrangendo desde o levantamento de requisitos e modelagem conceitual até à implementação de transações e controlo de acesso.

📋 Etapas do Projeto

1. Modelagem e Design

O projeto foi estruturado seguindo as melhores práticas de normalização, passando por três níveis de abstração:

Modelo Conceitual: Diagrama de Entidade-Relacionamento (DER) definindo as entidades principais como ALUNOS, FUNCIONARIO, CONTRATO e COBRANÇA.

Modelo Lógico: Estruturação das tabelas com chaves primárias e estrangeiras, incluindo especializações de funcionários (Professor e Serviços Gerais).

Modelo Físico: Scripts SQL para criação do schema escola_idiomas e todas as restrições de integridade.

2. Implementação SQL

A base de dados conta com scripts organizados para:

Criação e Inserção: Definição de tipos de dados e povoamento inicial para testes de consistência.

Consultas Avançadas: Mais de 20 queries desenvolvidas para extração de inteligência de negócio, tais como:

Contagem de alunos por idioma.

Cálculo automático de idade de funcionários.

Relatórios de contratos ordenados por data.

Agrupamento de cobranças por funcionário.

3. Segurança e Transações

Para garantir a robustez e a segurança dos dados, foram implementados:

Controlo de Acesso (DCL): Criação de múltiplos utilizadores e atribuição de perfis (Roles) como administrador, funcionario e cliente, com permissões granulares.

Gestão de Transações (TCL): Uso de START TRANSACTION, COMMIT, ROLLBACK e SAVEPOINTS para operações críticas, como a inserção coordenada de funcionários e atualização de salários, garantindo a atomicidade do sistema.

🛠️ Tecnologias Utilizadas

MySQL / MariaDB: Motor de base de dados.

SQL Power Architect / MySQL Workbench: Ferramentas de modelagem.

📁 Estrutura do Repositório

/modelagens: Contém os diagramas (Conceitual e Lógico) e a documentação de alterações de requisitos.


/projeto: Scripts de criação (database-1.sql), consultas (queries-1.sql), gestão de utilizadores (users.sql) e transações (transactions.sql).
