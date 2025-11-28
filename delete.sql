USE DonGiovanniBarber;

-- 1. Remover cliente sem autorização de WhatsApp
DELETE FROM Cliente
WHERE autorizacao_whatsapp = FALSE;

-- 2. Remover serviços abaixo de R$25,00
DELETE FROM Servico
WHERE preco < 25.00;

-- 3. Excluir agendamentos sem sinal pago
DELETE FROM Agendamento
WHERE sinal_pago = FALSE;
