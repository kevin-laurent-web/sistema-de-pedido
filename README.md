# Sistema de Pedidos

Banco de dados em PostgreSQL para um pequeno negócio.

## Tabelas
- **clientes**: quem compra
- **produtos**: o que é vendido
- **pedidos**: quem comprou e quando
- **itens_pedido**: produtos e quantidades de cada pedido

## O que o projeto responde
- Faturamento por produto

## Como testar
1. Abra o db-fiddle.com e escolha PostgreSQL.
2. Cole o conteúdo de `projeto.sql` no quadro da esquerda.
3. Clique em Run.

## O que aprendi
- Criar tabelas e inserir dados.
- Ligar tabelas com chaves estrangeiras.
- Consultar dados com JOIN, SUM e GROUP BY.
- Aprendi que o JOIN junta tabelas pelo id e GROUP BY faz a soma por produto.
