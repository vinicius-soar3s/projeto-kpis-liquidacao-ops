CREATE TABLE tb_status_liquidacao (
	id_status INT PRIMARY KEY,
	desc_status VARCHAR(50) NOT NULL
);
CREATE TABLE tb_participantes (
    id_participante INT PRIMARY KEY,
    nome_participante VARCHAR(100) NOT NULL,
    tipo_perfil VARCHAR(20)
);

CREATE TABLE tb_operacoes_liquidacao (
    id_operacao INTEGER PRIMARY KEY AUTOINCREMENT,
    data_operacao DATE NOT NULL,
    data_liquidacao DATE NOT NULL,
    id_participante INT,
    ativo_ticker VARCHAR(10) NOT NULL,
    quantidade INT NOT NULL,
    preco_unitario DECIMAL(18,4) NOT NULL,
    volume_financeiro DECIMAL(18,2) NOT NULL,
    id_status INT,
    FOREIGN KEY (id_participante) REFERENCES tb_participantes(id_participante),
    FOREIGN KEY (id_status) REFERENCES tb_status_liquidacao(id_status)
);

INSERT INTO tb_status_liquidacao (id_status, desc_status) VALUES 
(1, 'Liquidado'), 
(2, 'Pendente - Aguardando Saldo'), 
(3, 'Rejeitado - Break de Custódia'), 
(4, 'Cancelado pelo Participante');

INSERT INTO tb_participantes (id_participante, nome_participante, tipo_perfil) VALUES
(101, 'Alpha Asset Management', 'Institucional'), 
(102, 'Beta Fundo de Investimento', 'Fundo'), 
(103, 'Gama Corretora de Valores', 'Institucional'), 
(104, 'John Doe Capital', 'Varejo');

INSERT INTO tb_operacoes_liquidacao (data_operacao, data_liquidacao, id_participante, ativo_ticker, quantidade, preco_unitario, volume_financeiro, id_status) VALUES
('2026-05-25', '2026-05-27', 101, 'BBDC4', 50000, 14.20, 710000.00, 1),
('2026-05-26', '2026-05-27', 102, 'VALE3', 10000, 65.50, 655000.00, 2),
('2026-05-26', '2026-05-27', 103, 'PETR4', 30000, 38.00, 1140000.00, 3),
('2026-05-27', '2026-05-27', 104, 'ITUB4', 5000,  29.10, 145500.00, 1);

SELECT * FROM tb_operacoes_liquidacao;