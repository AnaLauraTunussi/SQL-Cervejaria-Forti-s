💻 Projeto: Criação e Manipulação de Dados em SQL (Mini-mundo Cervejaria Forti)

Este repositório contém os scripts SQL (DDL e DML) desenvolvidos para a implementação e manipulação de um banco de dados relacional (mini-mundo), seguindo o modelo lógico da Cervejaria Forti.

O objetivo do projeto é aplicar os conceitos de Data Definition Language (DDL) para criar a estrutura do banco e Data Manipulation Language (DML) para popular, consultar e gerenciar a integridade dos dados.

📌 1. Estrutura do Banco de Dados

O modelo implementado segue a estrutura lógica definida, abrangendo as seguintes tabelas e seus relacionamentos:

Usuario: Gerencia os usuários do sistema, incluindo administradores, vendedores e clientes (com base no atributo perfil).

Cliente: Armazena as informações cadastrais dos clientes.

Produto: Contém o catálogo de cervejas/produtos, incluindo preço e estoque.

Pedido: Registra as transações de compra feitas pelos clientes.

ItemPedido: Tabela de relacionamento N:N entre Pedido e Produto, registrando os detalhes de cada item dentro de um pedido específico (quantidade e preço no momento da compra).

🚀 2. Como Executar os Scripts

Os scripts estão contidos no arquivo único forti_dml_scripts.sql e foram escritos utilizando sintaxe SQL padrão, compatível com MySQL e facilmente adaptável a outros SGBDs (como PostgreSQL, alterando AUTO_INCREMENT para SERIAL, por exemplo).

Pré-requisitos

Um SGBD instalado (ex: MySQL, PostgreSQL).

Uma ferramenta de administração de banco de dados (ex: MySQL Workbench, DBeaver, pgAdmin).

Passos de Execução

Criação do Banco: Crie um novo banco de dados vazio no seu SGBD (ex: CREATE DATABASE cervejaria_forti;).

Seleção do Banco: Conecte-se ao banco de dados criado.

Execução do Script: Abra o arquivo forti_dml_scripts.sql na sua ferramenta de administração.

Ordem de Execução: Execute o script em sua totalidade ou bloco a bloco, respeitando a ordem:

Bloco 1 (DDL): Criação das tabelas e chaves.

Bloco 2 (INSERT): Inserção dos dados de exemplo.

Bloco 3 (SELECT): Consultas complexas para análise dos dados.

Bloco 4 (UPDATE/DELETE): Manipulação e manutenção da integridade dos dados.

📝 3. Conteúdo dos Scripts DML

O arquivo forti_dml_scripts.sql cobre todas as entregas obrigatórias:

A. Comandos de INSERT (Povoamento)

O bloco DML de INSERT preenche todas as cinco tabelas (Usuario, Cliente, Produto, Pedido, ItemPedido) com dados coerentes, garantindo a integridade referencial.

B. Comandos de SELECT (Consultas Complexas)

Foram implementadas 5 consultas, utilizando cláusulas como WHERE, JOIN, GROUP BY, ORDER BY e LIMIT:

Detalhes dos Pedidos e Nome do Cliente: Uso de JOIN e ORDER BY para listar pedidos.

Produtos com Estoque Baixo: Uso de WHERE e LIMIT para identificação de criticidade de estoque.

Valor Total de Cada Pedido: Uso de JOIN, SUM() e GROUP BY para calcular o valor total de pedidos.

Clientes que fizeram pedidos no estado de "SP": Uso de JOIN e DISTINCT para listar clientes de uma região.

Detalhes de um Pedido Específico (ID 3): Consulta com múltiplos JOINs para trazer informações detalhadas do produto e do usuário que o cadastrou.

C. Comandos de UPDATE e DELETE (Manutenção)

Três comandos de UPDATE e três de DELETE com condições (cláusula WHERE) foram implementados para demonstrar a manutenção e a integridade dos dados:

UPDATEs:

Atualização do status de um pedido específico.

Reajuste percentual de preço para todos os produtos de um determinado tipo.

Alteração do perfil de um usuário.

DELETEs:

Remoção de um pedido CANCELADO, demonstrando a ação ON DELETE CASCADE na tabela ItemPedido.

Remoção de um Produto (ID 4), exigindo a prévia exclusão dos seus itens associados em ItemPedido para manter a integridade.

Remoção de um Cliente (ID 3), após garantir que todos os pedidos a ele associados foram excluídos.

Autor: [Seu Nome/Nome de Usuário]
Disciplina: [Nome da Disciplina]
Data: Novembro de 2025