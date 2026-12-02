-- 01_estrutura.sql
-- Projeto Final BD1
-- Criação das tabelas e restrições (ordem compatível com dependências)

-- Tabelas sem dependências

CREATE TABLE categoria
(
    id_categoria  INTEGER,
    nome          VARCHAR(40)  NOT NULL,
    PRIMARY KEY(id_categoria),
    CONSTRAINT uq_categoria_nome UNIQUE (nome)                       
);

CREATE TABLE mesa
(
    id_mesa  INTEGER,
    numero   INTEGER  NOT NULL,
    lugares  INTEGER  NOT NULL,
    PRIMARY KEY(id_mesa),
    CONSTRAINT uq_mesa_numero  UNIQUE (numero),                      
    CONSTRAINT ck_mesa_lugares CHECK (lugares BETWEEN 1 AND 12)      
);

CREATE TABLE garcom
(
    id_garcom      INTEGER,
    nome           VARCHAR(100)  NOT NULL,
    matricula      VARCHAR(10)   NOT NULL,
    data_admissao  DATE          NOT NULL,
    ativo          BOOLEAN       NOT NULL DEFAULT TRUE,
    PRIMARY KEY(id_garcom),
    CONSTRAINT uq_garcom_matricula UNIQUE (matricula)               
);

-- Tabelas com chave estrangeira

CREATE TABLE item_cardapio
(
    id_item       INTEGER,
    nome          VARCHAR(60)   NOT NULL,
    descricao     VARCHAR(200),
    preco         DECIMAL(8,2)  NOT NULL,
    disponivel    BOOLEAN       NOT NULL DEFAULT TRUE,
    id_categoria  INTEGER       NOT NULL,
    PRIMARY KEY(id_item),
    CONSTRAINT uq_item_nome   UNIQUE (nome),                         
    CONSTRAINT ck_item_preco  CHECK (preco > 0),                     
    CONSTRAINT fk_item_categoria FOREIGN KEY (id_categoria)
        REFERENCES categoria (id_categoria)
        ON DELETE RESTRICT ON UPDATE CASCADE                         
);

CREATE TABLE pedido
(
    id_pedido        INTEGER,
    id_mesa          INTEGER       NOT NULL,
    id_garcom        INTEGER       NOT NULL,
    data_abertura    TIMESTAMP     NOT NULL DEFAULT CURRENT_TIMESTAMP,
    data_fechamento  TIMESTAMP,
    status           VARCHAR(10)   NOT NULL DEFAULT 'aberto',
    taxa_servico     DECIMAL(4,2)  NOT NULL DEFAULT 10.00,
    PRIMARY KEY(id_pedido),
    CONSTRAINT ck_pedido_status
        CHECK (status IN ('aberto', 'fechado', 'cancelado')),       
    CONSTRAINT ck_pedido_taxa
        CHECK (taxa_servico BETWEEN 0 AND 15),                       
    CONSTRAINT fk_pedido_mesa FOREIGN KEY (id_mesa)
        REFERENCES mesa (id_mesa)
        ON DELETE RESTRICT ON UPDATE CASCADE,                       
    CONSTRAINT fk_pedido_garcom FOREIGN KEY (id_garcom)
        REFERENCES garcom (id_garcom)
        ON DELETE RESTRICT ON UPDATE CASCADE                        
);

-- Tabela associativa: resolve o N:N entre pedido e item_cardapio

CREATE TABLE pedido_item
(
    id_pedido       INTEGER       NOT NULL,
    id_item         INTEGER       NOT NULL,
    quantidade      INTEGER       NOT NULL DEFAULT 1,
    preco_unitario  DECIMAL(8,2)  NOT NULL,
    PRIMARY KEY(id_pedido, id_item),                                 
    CONSTRAINT ck_pi_quantidade CHECK (quantidade >= 1),             
    CONSTRAINT ck_pi_preco      CHECK (preco_unitario >= 0),
    CONSTRAINT fk_pi_pedido FOREIGN KEY (id_pedido)
        REFERENCES pedido (id_pedido)
        ON DELETE CASCADE ON UPDATE CASCADE,                         
    CONSTRAINT fk_pi_item FOREIGN KEY (id_item)
        REFERENCES item_cardapio (id_item)
        ON DELETE RESTRICT ON UPDATE CASCADE                         
);