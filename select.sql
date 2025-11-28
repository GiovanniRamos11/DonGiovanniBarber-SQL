USE DonGiovanniBarber;

-- 1. Listar todos os clientes ordenados por nome
SELECT * FROM Cliente ORDER BY nome;

-- 2. Consultar agendamentos com JOIN completo
SELECT 
    A.agendamento_id,
    C.nome AS cliente,
    S.nome_servico,
    A.data_hora,
    A.tipo_agendamento
FROM Agendamento A
JOIN Cliente C ON A.cliente_id = C.cliente_id
JOIN Servico S ON A.servico_id = S.servico_id;

-- 3. Mostrar todos os agendamentos avulsos
SELECT * FROM Agendamento WHERE tipo_agendamento = 'avulso';

-- 4. Limitar o resultado aos 2 primeiros agendamentos
SELECT * FROM Agendamento LIMIT 2;

-- 5. Mostrar serviços acima de R$30,00
SELECT * FROM Servico WHERE preco > 30.00;
