-- 05_manipulacao.sql
-- Atualizações e exclusões com consultas de conferência (antes/depois).
-- Executar DEPOIS do 04_consultas.sql: altera o estado de referência.

-- U1 - UPDATE individual
-- Situação: o caixa fecha o pedido 9 (mesa 4).
-- antes: status 'aberto', fechamento vazio
SELECT id_pedido, status, data_fechamento FROM pedido WHERE id_pedido = 9;

UPDATE pedido
SET status          = 'fechado',
    data_fechamento = '2026-11-18 13:30'
WHERE id_pedido = 9;

-- depois: status 'fechado', fechamento às 13:30
SELECT id_pedido, status, data_fechamento FROM pedido WHERE id_pedido = 9;

-- U2 - UPDATE de vários registros por condição
-- Situação: o caixa conferiu os pedidos fechados abertos antes de 08/11.
-- antes: 4 pedidos (1, 2, 3 e 4) sem observação

SELECT id_pedido, status, data_abertura, observacao
FROM pedido
WHERE status = 'fechado' AND data_abertura < '2026-11-08'
ORDER BY id_pedido;

UPDATE pedido
SET observacao = 'Conferido no fechamento de caixa'
WHERE status = 'fechado'
  AND data_abertura < '2026-11-08';

-- depois: os mesmos 4 pedidos com a observação preenchida
SELECT id_pedido, status, data_abertura, observacao
FROM pedido
WHERE status = 'fechado' AND data_abertura < '2026-11-08'
ORDER BY id_pedido;

-- U3 - UPDATE com expressão/cálculo
-- Situação: reajuste de 8% no preço de todas as bebidas (categoria 3).
-- Pedidos já registrados não mudam, pois guardam o preco_unitario da venda.
-- antes: 7.00 / 12.00 / 5.00
SELECT id_item, nome, preco FROM item_cardapio WHERE id_categoria = 3 ORDER BY id_item;

UPDATE item_cardapio
SET preco = ROUND(preco * 1.08, 2)
WHERE id_categoria = 3;

-- depois: 7.56 / 12.96 / 5.40
SELECT id_item, nome, preco FROM item_cardapio WHERE id_categoria = 3 ORDER BY id_item;

-- D1 - DELETE por valor único
-- Situação: a categoria "Vinhos" foi criada mas nunca recebeu itens.
-- antes: 1 linha
SELECT * FROM categoria WHERE nome = 'Vinhos';

DELETE FROM categoria
WHERE nome = 'Vinhos';

-- depois: 0 linhas
SELECT * FROM categoria WHERE nome = 'Vinhos';

-- D2 - DELETE com tratamento de dependência (ON DELETE CASCADE)
-- Situação: remover do histórico os pedidos cancelados. Os itens desses
-- pedidos em pedido_item são apagados automaticamente pela FK em cascata.
-- antes: pedido 6 cancelado, com 1 item vinculado
SELECT id_pedido, status FROM pedido WHERE status = 'cancelado';
SELECT pi.* FROM pedido_item pi
INNER JOIN pedido p ON p.id_pedido = pi.id_pedido
WHERE p.status = 'cancelado';

DELETE FROM pedido
WHERE status = 'cancelado';

-- depois: nenhum pedido cancelado e nenhum item órfão do pedido 6
SELECT id_pedido, status FROM pedido WHERE status = 'cancelado';
SELECT * FROM pedido_item WHERE id_pedido = 6;

-- D3 - DELETE por chave composta
-- Situação: o cliente da mesa 5 desistiu da bruschetta no pedido 10 (aberto).
-- antes: 1 linha
SELECT * FROM pedido_item WHERE id_pedido = 10 AND id_item = 1;

DELETE FROM pedido_item
WHERE id_pedido = 10
  AND id_item   = 1;

-- depois: 0 linhas
SELECT * FROM pedido_item WHERE id_pedido = 10 AND id_item = 1;
