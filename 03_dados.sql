-- 03_dados.sql
-- Casos preparados de propósito:
-- categoria "Vinhos" sem itens e mesa 6 sem pedidos (ausência de vínculo)
-- garçom Eduardo Lima sem pedidos (ausência de vínculo)
-- item "Cheesecake..." nunca pedido (LEFT JOIN da Q08)
-- itens sem descrição (IS NULL da Q04)
-- pedidos nos três status; 29 registros em pedido_item (movimentação)

INSERT INTO categoria (id_categoria, nome) VALUES
(1, 'Entradas'),
(2, 'Pratos principais'),
(3, 'Bebidas'),
(4, 'Sobremesas'),
(5, 'Vinhos');

INSERT INTO mesa (id_mesa, numero, lugares) VALUES
(1, 1, 2),
(2, 2, 4),
(3, 3, 4),
(4, 4, 6),
(5, 5, 8),
(6, 6, 2);

INSERT INTO garcom (id_garcom, nome, matricula, data_admissao) VALUES
(1, 'Rafael Moreira', 'G001', '2023-03-01'),
(2, 'Beatriz Alves',  'G002', '2024-01-15'),
(3, 'Caio Ferreira',  'G003', '2024-07-10'),
(4, 'Daniela Souza',  'G004', '2025-02-03'),
(5, 'Eduardo Lima',   'G005', '2026-11-01');

INSERT INTO item_cardapio (id_item, nome, descricao, preco, disponivel, id_categoria) VALUES
(1,  'Bruschetta de tomate',          'Pão italiano com tomate, manjericão e azeite', 28.00, TRUE,  1),
(2,  'Bolinho de bacalhau',           'Porção com 6 unidades',                        36.00, TRUE,  1),
(3,  'Filé à parmegiana',             'Acompanha arroz e fritas',                     68.00, TRUE,  2),
(4,  'Risoto de cogumelos',           NULL,                                           62.00, TRUE,  2),
(5,  'Salmão grelhado',               'Acompanha legumes salteados',                  79.00, TRUE,  2),
(6,  'Feijoada individual',           'Servida às quartas e sábados',                 55.00, TRUE,  2),
(7,  'Refrigerante lata',             NULL,                                            7.00, TRUE,  3),
(8,  'Suco natural de laranja',       'Copo de 400 ml',                               12.00, TRUE,  3),
(9,  'Água mineral',                  'Garrafa de 500 ml',                             5.00, TRUE,  3),
(10, 'Pudim de leite',                'Receita da casa',                              18.00, TRUE,  4),
(11, 'Petit gâteau',                  'Com sorvete de creme',                         26.00, TRUE,  4),
(12, 'Cheesecake de frutas vermelhas com calda artesanal de amora e framboesa',
                                      'Lançamento previsto para dezembro',            24.00, FALSE, 4);

INSERT INTO pedido (id_pedido, id_mesa, id_garcom, data_abertura, data_fechamento, status, taxa_servico) VALUES
(1,  1, 1, '2026-11-02 12:10', '2026-11-02 13:05', 'fechado',   10.00),
(2,  2, 2, '2026-11-02 12:30', '2026-11-02 13:40', 'fechado',   10.00),
(3,  3, 1, '2026-11-05 19:15', '2026-11-05 20:30', 'fechado',   10.00),
(4,  4, 3, '2026-11-07 20:00', '2026-11-07 21:45', 'fechado',   12.00),
(5,  5, 2, '2026-11-08 13:00', '2026-11-08 14:50', 'fechado',   10.00),
(6,  1, 4, '2026-11-10 12:20', NULL,               'cancelado',  0.00),
(7,  2, 3, '2026-11-12 19:40', '2026-11-12 21:00', 'fechado',   10.00),
(8,  3, 1, '2026-11-14 20:10', '2026-11-14 21:20', 'fechado',    0.00),
(9,  4, 2, '2026-11-18 12:15', NULL,               'aberto',    10.00),
(10, 5, 4, '2026-11-18 12:40', NULL,               'aberto',    10.00);

INSERT INTO pedido_item (id_pedido, id_item, quantidade, preco_unitario) VALUES
-- pedido 1
(1, 3, 1, 68.00), (1, 7, 2,  7.00), (1, 10, 1, 18.00),
-- pedido 2
(2, 1, 1, 28.00), (2, 4, 2, 62.00), (2, 8, 2, 12.00),
-- pedido 3
(3, 2, 1, 36.00), (3, 5, 1, 79.00), (3, 3, 1, 68.00), (3, 9, 2, 5.00),
-- pedido 4
(4, 1, 2, 28.00), (4, 6, 4, 55.00), (4, 7, 4,  7.00), (4, 11, 2, 26.00),
-- pedido 5
(5, 2, 2, 36.00), (5, 3, 3, 68.00), (5, 5, 2, 79.00), (5, 8, 3, 12.00), (5, 10, 3, 18.00),
-- pedido 6 (cancelado)
(6, 7, 1,  7.00),
-- pedido 7 (salmão em promoção)
(7, 4, 1, 62.00), (7, 5, 1, 75.00), (7, 9, 1, 5.00),
-- pedido 8 (pudim com desconto)
(8, 6, 2, 55.00), (8, 8, 2, 12.00), (8, 10, 2, 16.00),
-- pedido 9 (aberto)
(9, 3, 2, 68.00), (9, 7, 2,  7.00),
-- pedido 10 (aberto)
(10, 1, 1, 28.00);