-- 02_alteracoes.sql


-- ALT1: alguns nomes de pratos não cabiam em 60 caracteres
--       (ex.: "Cheesecake de frutas vermelhas com calda artesanal de amora e framboesa")
ALTER TABLE item_cardapio
    ALTER COLUMN nome TYPE VARCHAR(80);

-- ALT2: o caixa pediu um campo livre para anotações no pedido
ALTER TABLE pedido
    ADD COLUMN observacao VARCHAR(200);

-- ALT3: regra de coerência identificada depois da primeira versão:
--       o fechamento, se informado, não pode ser anterior à abertura
ALTER TABLE pedido
    ADD CONSTRAINT ck_pedido_fechamento
    CHECK (data_fechamento IS NULL OR data_fechamento >= data_abertura);
