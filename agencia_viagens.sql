
CREATE TABLE fornecedor (
    cnpj VARCHAR(14) PRIMARY KEY NOT NULL,
    nome_empresa VARCHAR(100) NOT NULL,
    contato VARCHAR(100)
);

CREATE TABLE servico (
    id_servico INT AUTO_INCREMENT PRIMARY KEY,
    descricao VARCHAR(200) NOT NULL,
    categoria VARCHAR(50) NOT NULL,
    cnpj_fornecedor VARCHAR(14) NOT NULL,

    CONSTRAINT fk_servico_fornecedor
    FOREIGN KEY (cnpj_fornecedor)
    REFERENCES fornecedor(cnpj)
    ON DELETE RESTRICT
    ON UPDATE CASCADE
);

CREATE TABLE pacote (
    id_pacote INT AUTO_INCREMENT PRIMARY KEY,
    nome_pacote VARCHAR(100) NOT NULL
);

CREATE TABLE pacote_servico (
    id_pacote INT NOT NULL,
    id_servico INT NOT NULL,

    PRIMARY KEY (id_pacote, id_servico),

    CONSTRAINT fk_ps_pacote
    FOREIGN KEY (id_pacote)
    REFERENCES pacote(id_pacote)
    ON DELETE CASCADE
    ON UPDATE CASCADE,

    CONSTRAINT fk_ps_servico
    FOREIGN KEY (id_servico)
    REFERENCES servico(id_servico)
    ON DELETE RESTRICT
    ON UPDATE CASCADE
);

CREATE TABLE vendedor (
    matricula INT PRIMARY KEY NOT NULL,
    nome VARCHAR(100) NOT NULL
);

CREATE TABLE venda (
    id_venda INT AUTO_INCREMENT PRIMARY KEY,
    data_venda DATE NOT NULL,
    valor_total DECIMAL(10,2) NOT NULL,
    matricula INT NOT NULL,

    CONSTRAINT fk_venda_vendedor
    FOREIGN KEY (matricula)
    REFERENCES vendedor(matricula)
    ON DELETE RESTRICT
    ON UPDATE CASCADE
);

CREATE TABLE recebimento_cliente (
    id_recebimento INT AUTO_INCREMENT PRIMARY KEY,
    id_venda INT UNIQUE NOT NULL,
    forma_pagamento VARCHAR(30) NOT NULL,
    valor_recebido DECIMAL(10,2) NOT NULL,
    status VARCHAR(20) NOT NULL,

    CONSTRAINT fk_recebimento_venda
    FOREIGN KEY (id_venda)
    REFERENCES venda(id_venda)
    ON DELETE CASCADE
);

CREATE TABLE pagamento_fornecedor (
    id_pagamento INT AUTO_INCREMENT PRIMARY KEY,
    id_venda INT NOT NULL,
    valor_custo DECIMAL(10,2) NOT NULL,
    data_limite DATE NOT NULL,

    CONSTRAINT fk_pagamento_venda
    FOREIGN KEY (id_venda)
    REFERENCES venda(id_venda)
    ON DELETE CASCADE
);

CREATE TABLE comissao (
    id_comissao INT AUTO_INCREMENT PRIMARY KEY,
    id_venda INT UNIQUE NOT NULL,
    valor_comissao DECIMAL(10,2) NOT NULL,

    CONSTRAINT fk_comissao_venda
    FOREIGN KEY (id_venda)
    REFERENCES venda(id_venda)
    ON DELETE CASCADE
);



INSERT INTO fornecedor
(cnpj, nome_empresa, contato)
VALUES
('12345678000199', 'CVC Operadora', '(11)99999-9999');



INSERT INTO servico
(descricao, categoria, cnpj_fornecedor)
VALUES
('Passagem Aérea Recife-São Paulo', 'Transporte', '12345678000199');

INSERT INTO servico
(descricao, categoria, cnpj_fornecedor)
VALUES
('Hospedagem Hotel 5 Estrelas', 'Hospedagem', '12345678000199');



INSERT INTO pacote
(nome_pacote)
VALUES
('Pacote Nordeste Premium');



INSERT INTO pacote_servico
(id_pacote, id_servico)
VALUES
(1,1);

INSERT INTO pacote_servico
(id_pacote, id_servico)
VALUES
(1,2);



INSERT INTO vendedor
(matricula, nome)
VALUES
(1001, 'João Silva');



INSERT INTO venda
(data_venda, valor_total, matricula)
VALUES
('2025-06-10', 3500.00, 1001);



INSERT INTO recebimento_cliente
(id_venda, forma_pagamento, valor_recebido, status)
VALUES
(1, 'Cartão de Crédito', 3500.00, 'Pago');



INSERT INTO pagamento_fornecedor
(id_venda, valor_custo, data_limite)
VALUES
(1, 2500.00, '2025-06-20');



INSERT INTO comissao
(id_venda, valor_comissao)
VALUES
(1, 350.00);
