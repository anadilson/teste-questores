
CREATE TABLE modelo (
    id integer NOT NULL,
    descricao VARCHAR(10),
	CONSTRAINT pk_modelo PRIMARY KEY (id)
);

CREATE SEQUENCE gen_modelo_id;

CREATE OR ALTER TRIGGER trg_modelo_id FOR modelo
BEFORE INSERT
AS
BEGIN
  IF (NEW.ID IS NULL) THEN
    NEW.ID = gen_id(gen_modelo_id, 1);
END;




CREATE TABLE cliente (
    id integer NOT NULL,
    nome VARCHAR(50),
    cliente_cpf VARCHAR(11),
	CONSTRAINT pk_cliente PRIMARY KEY (id)
);


CREATE SEQUENCE gen_cliente_id;

CREATE OR ALTER TRIGGER trg_cliente_id FOR cliente
BEFORE INSERT
AS
BEGIN
  IF (NEW.ID IS NULL) THEN
    NEW.ID = gen_id(gen_cliente_id, 1);
END;




CREATE TABLE venda (
	id integer NOT NULL,
	id_cliente INTEGER NOT NULL,
	id_modelo INTEGER NOT NULL,
	ano_lancamento SMALLINT,
    quantidade_compra SMALLINT DEFAULT 0 NOT NULL,
    data_venda DATE DEFAULT '12/30/1899',
	CONSTRAINT pk_vendas PRIMARY KEY (id),
	CONSTRAINT fk_id_cliente_venda FOREIGN KEY (id_cliente) REFERENCES cliente(id),
	CONSTRAINT fk_id_modelo_venda FOREIGN KEY (id_modelo) REFERENCES modelo(id)
);

CREATE SEQUENCE gen_venda_id;

CREATE OR ALTER TRIGGER trg_venda_id FOR venda
BEFORE INSERT
AS
BEGIN
  IF (NEW.ID IS NULL) THEN
    NEW.ID = gen_id(gen_venda_id, 1);
END;


-- QUESTÃO - 4
CREATE TABLE produtoregra (
    id integer NOT NULL,
    descricao VARCHAR(10),
    CONSTRAINT pk_produtoregra PRIMARY KEY (id)
);   
 
CREATE TABLE produto (
    id integer NOT NULL,
    descricao VARCHAR(10),
    id_produtoregra integer,
	CONSTRAINT pk_produto PRIMARY KEY (id),
	CONSTRAINT fk_id_produtoregra_produto FOREIGN KEY (id_produtoregra) REFERENCES produtoregra(id)
);

CREATE SEQUENCE gen_produto_id;

CREATE OR ALTER TRIGGER trg_produto_id FOR produto
BEFORE INSERT
AS
BEGIN
  IF (NEW.ID IS NULL) THEN
    NEW.ID = gen_id(gen_produto_id, 1);
END;



