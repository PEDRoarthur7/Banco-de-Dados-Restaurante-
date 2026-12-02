-- 04_consultas.sql

-- Q01 - Filtro com comparação e AND
-- Pergunta: Quais itens disponíveis no cardápio custam mais de R$ 50,00?

SELECT nome, preco
FROM item_cardapio
WHERE disponivel = TRUE
  AND preco > 50
ORDER BY preco DESC;


-- Q02 - Filtro com ILIKE e OR
-- Pergunta: Quais itens do cardápio são pratos com peixe
--           (salmão ou bacalhau), para um cliente que pediu peixe?

SELECT nome, descricao, preco
FROM item_cardapio
WHERE nome ILIKE '%salmão%'
   OR nome ILIKE '%bacalhau%';

-- Q03 - Filtro com BETWEEN
-- Pergunta: Quais pedidos foram fechados entre 01/11 e 10/11/2026?

SELECT id_pedido, data_abertura, data_fechamento
FROM pedido
WHERE status = 'fechado'
  AND data_fechamento BETWEEN '2026-11-01 00:00' AND '2026-11-10 23:59:59'
ORDER BY data_fechamento;

-- Q04 - Filtro com IS NULL e IN
-- Pergunta: Quais pratos principais ou bebidas estão sem descrição
--           (para o gerente completar o cardápio)?

SELECT id_item, nome, id_categoria
FROM item_cardapio
WHERE descricao IS NULL
  AND id_categoria IN (2, 3);   -- 2 = Pratos principais, 3 = Bebidas


-- Q05 - ORDER BY e LIMIT
-- Pergunta: Quais foram os 3 atendimentos (pedidos fechados) mais demorados?

SELECT id_pedido,
       data_abertura,
       data_fechamento,
       data_fechamento - data_abertura AS duracao
FROM pedido
WHERE status = 'fechado'
ORDER BY duracao DESC
LIMIT 3;

-
-- Q06 - INNER JOIN (3 tabelas)[P3]
-- Pergunta: Quais pedidos estão abertos agora, em qual mesa e com qual garçom?

SELECT p.id_pedido,
       m.numero AS mesa,
       g.nome   AS garcom,
       p.data_abertura
FROM pedido p
INNER JOIN mesa   m ON m.id_mesa   = p.id_mesa
INNER JOIN garcom g ON g.id_garcom = p.id_garcom
WHERE p.status = 'aberto'
ORDER BY p.data_abertura;


-- Q07 - INNER JOIN (5 tabelas)[P5]
-- Pergunta: Qual o consumo detalhado do pedido 4 (itens, quantidades,
--           subtotais, mesa e garçom)?

SELECT p.id_pedido,
       m.numero                          AS mesa,
       g.nome                            AS garcom,
       i.nome                            AS item,
       pi.quantidade,
       pi.preco_unitario,
       pi.quantidade * pi.preco_unitario AS subtotal
FROM pedido p
INNER JOIN mesa          m  ON m.id_mesa   = p.id_mesa
INNER JOIN garcom        g  ON g.id_garcom = p.id_garcom
INNER JOIN pedido_item   pi ON pi.id_pedido = p.id_pedido
INNER JOIN item_cardapio i  ON i.id_item   = pi.id_item
WHERE p.id_pedido = 4
ORDER BY subtotal DESC;


-- Q08 - LEFT JOIN com registros sem correspondência[P4]
-- Pergunta: Quais itens do cardápio nunca foram pedidos?

SELECT i.id_item, i.nome, i.disponivel
FROM item_cardapio i
LEFT JOIN pedido_item pi ON pi.id_item = i.id_item
WHERE pi.id_pedido IS NULL;

-- Q09 - Agregação (COUNT e SUM) com GROUP BY[P1]
-- Pergunta: Quais itens são os mais vendidos em quantidade,
--           considerando apenas pedidos fechados?

SELECT i.nome,
       COUNT(*)           AS qtd_pedidos,
       SUM(pi.quantidade) AS unidades_vendidas
FROM item_cardapio i
INNER JOIN pedido_item pi ON pi.id_item = i.id_item
INNER JOIN pedido p       ON p.id_pedido = pi.id_pedido
WHERE p.status = 'fechado'
GROUP BY i.nome
ORDER BY unidades_vendidas DESC, i.nome;


-- Q10 - Agregação (COUNT, SUM e AVG) com GROUP BY[P2]
-- Pergunta: Quanto cada garçom vendeu em pedidos fechados, quantos
--           pedidos atendeu e qual foi o seu ticket médio?

SELECT g.nome,
       COUNT(t.id_pedido)    AS pedidos,
       SUM(t.total)          AS total_vendido,
       ROUND(AVG(t.total),2) AS ticket_medio
FROM garcom g
INNER JOIN (SELECT p.id_pedido, p.id_garcom,
                   SUM(pi.quantidade * pi.preco_unitario) AS total
            FROM pedido p
            INNER JOIN pedido_item pi ON pi.id_pedido = p.id_pedido
            WHERE p.status = 'fechado'
            GROUP BY p.id_pedido, p.id_garcom) t ON t.id_garcom = g.id_garcom
GROUP BY g.nome
ORDER BY total_vendido DESC;


-- Q11 - GROUP BY com HAVING[P6]
-- Pergunta: Quais categorias faturaram mais de R$ 150,00 em pedidos
--           fechados entre 01/11 e 15/11/2026, e qual o preço médio praticado?

SELECT c.nome                                 AS categoria,
       SUM(pi.quantidade * pi.preco_unitario) AS faturamento,
       ROUND(AVG(pi.preco_unitario), 2)       AS preco_medio_praticado
FROM categoria c
INNER JOIN item_cardapio i ON i.id_categoria = c.id_categoria
INNER JOIN pedido_item  pi ON pi.id_item     = i.id_item
INNER JOIN pedido       p  ON p.id_pedido    = pi.id_pedido
WHERE p.status = 'fechado'
  AND p.data_abertura BETWEEN '2026-11-01 00:00' AND '2026-11-15 23:59:59'
GROUP BY c.nome
HAVING SUM(pi.quantidade * pi.preco_unitario) > 150
ORDER BY faturamento DESC;


-- Q12 - Consulta elaborada com subconsulta
-- Pergunta: Quais itens tiveram faturamento (em pedidos fechados) acima
--           da média de faturamento dos itens vendidos?

SELECT i.nome,
       SUM(pi.quantidade * pi.preco_unitario) AS faturamento
FROM item_cardapio i
INNER JOIN pedido_item pi ON pi.id_item  = i.id_item
INNER JOIN pedido p       ON p.id_pedido = pi.id_pedido
WHERE p.status = 'fechado'
GROUP BY i.nome
HAVING SUM(pi.quantidade * pi.preco_unitario) > (
    SELECT AVG(fat.total)
    FROM (SELECT SUM(pi2.quantidade * pi2.preco_unitario) AS total
          FROM pedido_item pi2
          INNER JOIN pedido p2 ON p2.id_pedido = pi2.id_pedido
          WHERE p2.status = 'fechado'
          GROUP BY pi2.id_item) AS fat
)
ORDER BY faturamento DESC;
