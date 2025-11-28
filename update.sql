USE DonGiovanniBarber;

-- 1. Atualizar telefone do cliente 1
UPDATE Cliente
SET telefone = '11955554444'
WHERE cliente_id = 1;

-- 2. Alterar preço do serviço "Social"
UPDATE Servico
SET preco = 32.00
WHERE nome_servico = 'Social';

-- 3. Atualizar sinal pago do agendamento 3
UPDATE Agendamento
SET sinal_pago = TRUE
WHERE agendamento_id = 3;
