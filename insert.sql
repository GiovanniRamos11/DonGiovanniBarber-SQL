USE DonGiovanniBarber;

INSERT INTO Cliente (nome, cpf, telefone, email, endereco, autorizacao_whatsapp)
VALUES
('João Silva', '12345678901', '11988887777', 'joao@email.com', 'Rua 1, 100', TRUE),
('Carlos Mendes', '98765432100', '11999995555', 'carlos@email.com', 'Rua 2, 200', FALSE),
('Felipe Rocha', '55544433322', '11977776666', 'felipe@email.com', 'Rua 3, 300', TRUE);

INSERT INTO Servico (nome_servico, preco)
VALUES
('Degradê', 35.00),
('Social', 30.00),
('Barba', 20.00),
('Mid Fade', 40.00),
('Low Fade', 38.00);

INSERT INTO Agendamento (cliente_id, servico_id, data_hora, tipo_agendamento, sinal_pago)
VALUES
(1, 1, '2025-01-10 14:00:00', 'avulso', TRUE),
(2, 2, '2025-01-11 16:30:00', 'mensal', TRUE),
(3, 3, '2025-01-12 13:00:00', 'avulso', FALSE);
