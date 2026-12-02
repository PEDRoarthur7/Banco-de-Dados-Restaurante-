-- 06_testes_integridade.sql
-- Cada teste está entre BEGIN e ROLLBACK, de modo que o estado da base
-- é restaurado mesmo após o erro.

-- T1 - Duplicidade de valor único (RN04: matrícula do garçom é única)
-- Esperado: rejeição por violação de UNIQUE
BEGIN;
INSERT INTO garcom (id_garcom, nome, matricula, data_admissao)
VALUES (99, 'Garçom Teste', 'G001', '2026-11-18');
ROLLBACK;

-- T2 - Referência a registro inexistente (RN05: pedido exige mesa cadastrada)
-- Esperado: rejeição por violação de FOREIGN KEY

BEGIN;
INSERT INTO pedido (id_pedido, id_mesa, id_garcom)
VALUES (99, 999, 1);
ROLLBACK;

-- T3 - Ausência de valor obrigatório (preço do item é NOT NULL)
-- Esperado: rejeição por violação de NOT NULL

BEGIN;
INSERT INTO item_cardapio (id_item, nome, id_categoria)
VALUES (99, 'Item sem preço', 1);
ROLLBACK;

-- T4 - Violação de CHECK (RN07: taxa de serviço entre 0 e 15%)
-- Esperado: rejeição por violação de CHECK

BEGIN;
INSERT INTO pedido (id_pedido, id_mesa, id_garcom, taxa_servico)
VALUES (99, 1, 1, 20.00);
ROLLBACK;

-- T5 (extra) - Exclusão de registro referenciado (RN09: ON DELETE RESTRICT)
-- Esperado: rejeição, pois o garçom 1 possui pedidos

BEGIN;
DELETE FROM garcom WHERE id_garcom = 1;
ROLLBACK;

-- T6 (extra) - Item repetido no mesmo pedido (RN08: PK composta)
-- Esperado: rejeição por duplicidade de chave primária

BEGIN;
INSERT INTO pedido_item (id_pedido, id_item, quantidade, preco_unitario)
VALUES (1, 3, 1, 68.00);
ROLLBACK;