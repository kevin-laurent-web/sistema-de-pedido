CREATE TABLE produtos (
    id    SERIAL PRIMARY KEY,
    nome  VARCHAR(100) NOT NULL,
    preco DECIMAL(10,2) NOT NULL
);

INSERT INTO produtos (nome, preco) VALUES
    ('X-Salada', 22.50),
    ('Suco de laranja', 9.00),
    ('X-tudo', 35.00);
    
CREATE TABLE clientes (
    id       SERIAL PRIMARY KEY,
    nome     VARCHAR(100) NOT NULL,
    telefone VARCHAR(20)
);

INSERT INTO clientes (nome, telefone) VALUES
    ('Ana', '51 90000-0001'),
    ('Bruno', '51 90000-0002'),
    ('Marcos', '51 90000-0003');
    
CREATE TABLE pedidos (
    id          SERIAL PRIMARY KEY,
    cliente_id  INTEGER NOT NULL REFERENCES clientes(id),
    data_pedido DATE DEFAULT CURRENT_DATE
);

INSERT INTO pedidos (cliente_id) VALUES
    (1),
    (2),
    (3);
    
CREATE TABLE itens_pedido (
    id         SERIAL PRIMARY KEY,
    pedido_id  INTEGER NOT NULL REFERENCES pedidos(id),
    produto_id INTEGER NOT NULL REFERENCES produtos(id),
    quantidade INTEGER NOT NULL CHECK (quantidade > 0)
);

INSERT INTO itens_pedido (pedido_id, produto_id, quantidade) VALUES
    (1, 1, 2),
    (1, 2, 1),
    (2, 2, 3),
    (3, 3, 2);


-- Consulta: faturamento por produto

SELECT * FROM produtos;
SELECT * FROM clientes;

SELECT pedidos.id, clientes.nome, pedidos.data_pedido
FROM pedidos
JOIN clientes ON clientes.id = pedidos.cliente_id;

SELECT clientes.nome AS cliente,
       produtos.nome AS produto,
       itens_pedido.quantidade
FROM itens_pedido
JOIN pedidos  ON pedidos.id  = itens_pedido.pedido_id
JOIN clientes ON clientes.id = pedidos.cliente_id
JOIN produtos ON produtos.id = itens_pedido.produto_id;

SELECT produtos.nome,
       SUM(itens_pedido.quantidade* produtos.preco) AS total_vendido   
FROM itens_pedido
JOIN produtos ON produtos.id = itens_pedido.produto_id
GROUP BY produtos.nome
ORDER BY total_vendido ASC;                           

