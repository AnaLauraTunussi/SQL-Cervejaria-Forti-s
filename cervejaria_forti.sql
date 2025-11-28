-- ===================================================================
-- 1. DDL (Data Definition Language) - Criação da Estrutura das Tabelas
-- Este bloco deve ser executado primeiro.
-- Utilizando sintaxe comum (compatível com MySQL, ajustável para PostgreSQL)
-- ===================================================================

-- Criação da tabela Usuario
CREATE TABLE Usuario (
    id_usuario INT PRIMARY KEY AUTO_INCREMENT, -- Use SERIAL para PostgreSQL
    nome VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    cpf VARCHAR(14) UNIQUE,
    perfil VARCHAR(50) NOT NULL -- Ex: 'ADMIN', 'VENDEDOR', 'CLIENTE'
);

-- Criação da tabela Cliente
CREATE TABLE Cliente (
    id_cliente INT PRIMARY KEY AUTO_INCREMENT, -- Use SERIAL para PostgreSQL
    nome VARCHAR(100) NOT NULL,
    cpf VARCHAR(14) UNIQUE,
    telefone VARCHAR(15),
    rua VARCHAR(150),
    bairro VARCHAR(100),
    cidade VARCHAR(100),
    estado CHAR(2)
);

-- Criação da tabela Produto
CREATE TABLE Produto (
    id_produto INT PRIMARY KEY AUTO_INCREMENT, -- Use SERIAL para PostgreSQL
    nome VARCHAR(100) NOT NULL,
    preco DECIMAL(10, 2) NOT NULL,
    tipo VARCHAR(50),
    quantidade_estoque INT NOT NULL DEFAULT 0,
    id_usuario INT, -- FK do usuário que cadastrou o produto
    
    FOREIGN KEY (id_usuario) REFERENCES Usuario(id_usuario)
);

-- Criação da tabela Pedido
CREATE TABLE Pedido (
    id_pedido INT PRIMARY KEY AUTO_INCREMENT, -- Use SERIAL para PostgreSQL
    data_pedido DATETIME NOT NULL DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(50) NOT NULL, -- Ex: 'PENDENTE', 'ENVIADO', 'ENTREGUE', 'CANCELADO'
    id_cliente INT NOT NULL,
    
    FOREIGN KEY (id_cliente) REFERENCES Cliente(id_cliente)
);

-- Criação da tabela ItemPedido (N:N entre Pedido e Produto)
CREATE TABLE ItemPedido (
    id_item INT PRIMARY KEY AUTO_INCREMENT, -- Use SERIAL para PostgreSQL
    id_pedido INT NOT NULL,
    id_produto INT NOT NULL,
    quantidade INT NOT NULL,
    preco_unitario DECIMAL(10, 2) NOT NULL, -- Preço do produto no momento do pedido

    FOREIGN KEY (id_pedido) REFERENCES Pedido(id_pedido) ON DELETE CASCADE, -- Se o Pedido for excluído, os itens também são
    FOREIGN KEY (id_produto) REFERENCES Produto(id_produto),
    -- Garante que um produto só apareça uma vez por pedido (se necessário)
    UNIQUE KEY uk_item_pedido (id_pedido, id_produto) 
);

-- ===================================================================
-- 2. DML (Data Manipulation Language) - Comandos de INSERT
-- Povoando as tabelas com dados de exemplo.
-- ===================================================================

-- Inserção na tabela Usuario
INSERT INTO Usuario (nome, email, cpf, perfil) VALUES
('Admin Geral', 'admin@forti.com', '111.111.111-11', 'ADMIN'),       -- id_usuario 1
('Joana Vendedora', 'joana.vendas@forti.com', '222.222.222-22', 'VENDEDOR'), -- id_usuario 2
('Carlos Cliente', 'carlos@email.com', '333.333.333-33', 'CLIENTE');    -- id_usuario 3

-- Inserção na tabela Cliente
INSERT INTO Cliente (nome, cpf, telefone, rua, bairro, cidade, estado) VALUES
('Carlos Cliente', '333.333.333-33', '(11) 98765-4321', 'Rua A', 'Centro', 'São Paulo', 'SP'), -- id_cliente 1
('Maria Silva', '444.444.444-44', '(21) 99999-8888', 'Av. B', 'Copacabana', 'Rio de Janeiro', 'RJ'), -- id_cliente 2
('Pedro Souza', '555.555.555-55', '(31) 55555-1234', 'Rua C', 'Savassi', 'Belo Horizonte', 'MG'); -- id_cliente 3

-- Inserção na tabela Produto
INSERT INTO Produto (nome, preco, tipo, quantidade_estoque, id_usuario) VALUES
('Pilsen Clássica', 9.50, 'Lager', 1500, 2), -- id_produto 1
('IPA Duplo Malte', 15.90, 'IPA', 850, 2),   -- id_produto 2
('Witbier Trigo', 12.00, 'Wheat', 200, 1),   -- id_produto 3 (Baixo estoque - para teste de consulta)
('Stout Imperial', 25.00, 'Stout', 50, 1);   -- id_produto 4 (Muito baixo estoque)

-- Inserção na tabela Pedido
INSERT INTO Pedido (id_cliente, data_pedido, status) VALUES
(1, '2025-11-20 10:00:00', 'ENTREGUE'),        -- id_pedido 1 (Carlos - SP)
(2, '2025-11-25 14:30:00', 'PENDENTE'),        -- id_pedido 2 (Maria - RJ)
(3, '2025-11-27 09:00:00', 'EM PROCESSAMENTO'), -- id_pedido 3 (Pedro - MG)
(1, '2025-11-27 15:00:00', 'CANCELADO');       -- id_pedido 4 (Carlos - SP - para teste de DELETE)

-- Inserção na tabela ItemPedido
-- Itens do Pedido 1 (Carlos)
INSERT INTO ItemPedido (id_pedido, id_produto, quantidade, preco_unitario) VALUES
(1, 1, 10, 9.50), -- 10 Pilsen
(1, 2, 5, 15.90); -- 5 IPA

-- Itens do Pedido 2 (Maria)
INSERT INTO ItemPedido (id_pedido, id_produto, quantidade, preco_unitario) VALUES
(2, 3, 15, 12.00); -- 15 Witbier

-- Itens do Pedido 3 (Pedro)
INSERT INTO ItemPedido (id_pedido, id_produto, quantidade, preco_unitario) VALUES
(3, 4, 2, 25.00), -- 2 Stout
(3, 1, 8, 9.50);  -- 8 Pilsen

-- Itens do Pedido 4 (Cancelado - para teste de DELETE)
INSERT INTO ItemPedido (id_pedido, id_produto, quantidade, preco_unitario) VALUES
(4, 2, 3, 15.90);


-- ===================================================================
-- 3. DML - Comandos de SELECT (Consultas Complexas)
-- ===================================================================

-- Consulta 1: Detalhes dos Pedidos e Nome do Cliente
-- Objetivo: Listar todos os pedidos, a data e o nome completo do cliente, ordenados pelo mais recente.
SELECT
    p.id_pedido,
    p.data_pedido,
    p.status,
    c.nome AS nome_cliente
FROM Pedido p
JOIN Cliente c ON p.id_cliente = c.id_cliente
ORDER BY p.data_pedido DESC;

-- Consulta 2: Produtos com Estoque Baixo
-- Objetivo: Listar o nome dos produtos com menos de 300 unidades em estoque, limitando aos 3 mais críticos.
SELECT
    nome,
    tipo,
    quantidade_estoque
FROM Produto
WHERE quantidade_estoque < 300
ORDER BY quantidade_estoque ASC
LIMIT 3;

-- Consulta 3: Valor Total de Cada Pedido
-- Objetivo: Calcular o valor total de cada pedido (somando quantidade * preco_unitario de cada item).
SELECT
    p.id_pedido,
    p.status,
    c.nome AS nome_cliente,
    SUM(ip.quantidade * ip.preco_unitario) AS valor_total
FROM Pedido p
JOIN Cliente c ON p.id_cliente = c.id_cliente
JOIN ItemPedido ip ON p.id_pedido = ip.id_pedido
GROUP BY p.id_pedido, p.status, c.nome
ORDER BY valor_total DESC;

-- Consulta 4: Clientes que fizeram pedidos no estado de "SP"
-- Objetivo: Listar os nomes e e-mails dos clientes que fizeram pedidos em São Paulo.
SELECT DISTINCT
    c.nome,
    c.email,
    c.cidade,
    c.estado
FROM Cliente c
JOIN Pedido p ON c.id_cliente = p.id_cliente
WHERE c.estado = 'SP';


-- Consulta 5: Detalhes de um Pedido Específico (ID 3)
-- Objetivo: Exibir todos os produtos de um pedido, com suas quantidades, preços unitários e nome do vendedor que cadastrou o produto.
SELECT
    p.id_pedido,
    pr.nome AS nome_produto,
    ip.quantidade,
    ip.preco_unitario,
    u.nome AS vendedor_cadastro
FROM Pedido p
JOIN ItemPedido ip ON p.id_pedido = ip.id_pedido
JOIN Produto pr ON ip.id_produto = pr.id_produto
JOIN Usuario u ON pr.id_usuario = u.id_usuario
WHERE p.id_pedido = 3;


-- ===================================================================
-- 4. DML - Comandos de UPDATE e DELETE com Condições
-- ===================================================================

-- Comandos de UPDATE
-- ------------------

-- UPDATE 1: Mudar o status do Pedido 2 de 'PENDENTE' para 'ENVIADO'
UPDATE Pedido
SET status = 'ENVIADO'
WHERE id_pedido = 2 AND status = 'PENDENTE';

-- UPDATE 2: Reajustar em 10% o preço de todos os produtos do tipo 'IPA'
UPDATE Produto
SET preco = preco * 1.10
WHERE tipo = 'IPA';

-- UPDATE 3: Mudar o perfil do usuário 'Carlos Cliente' de 'CLIENTE' para 'VENDEDOR'
UPDATE Usuario
SET perfil = 'VENDEDOR'
WHERE email = 'carlos@email.com';


-- Comandos de DELETE
-- ------------------

-- DELETE 1: Remover o Pedido 4 (CANCELADO) e seus itens.
-- (A chave estrangeira 'ON DELETE CASCADE' em ItemPedido garante que os itens sejam deletados automaticamente)
DELETE FROM Pedido
WHERE id_pedido = 4 AND status = 'CANCELADO';

-- DELETE 2: Remover o produto 'Stout Imperial' (ID 4)
-- ATENÇÃO: É necessário remover primeiro os itens de pedidos que usam este produto.
-- Neste caso, o ItemPedido com id_produto=4 (do Pedido 3) será deletado primeiro
DELETE FROM ItemPedido
WHERE id_produto = 4;

DELETE FROM Produto
WHERE id_produto = 4;

-- DELETE 3: Remover um Cliente de teste (ID 3 - Pedro Souza)
-- Condição: O cliente deve ter zero pedidos (ou seus pedidos já foram deletados)
-- Neste caso, como o Pedido 3 (originalmente feito por Pedro) teve seu item deletado no passo anterior, 
-- vamos garantir que não há pedidos restantes para o cliente 3 antes de deletar.
DELETE FROM Pedido
WHERE id_cliente = 3;

DELETE FROM Cliente
WHERE id_cliente = 3;

-- Comandos de SELECT de verificação após manipulação
-- -------------------------------------------------
SELECT * FROM Produto;
SELECT * FROM Pedido;
SELECT * FROM Cliente;