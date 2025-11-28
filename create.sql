CREATE DATABASE IF NOT EXISTS DonGiovanniBarber;
USE DonGiovanniBarber;

CREATE TABLE Cliente (
    cliente_id INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    cpf CHAR(11) NOT NULL UNIQUE,
    telefone VARCHAR(20) NOT NULL,
    email VARCHAR(100),
    endereco VARCHAR(255),
    autorizacao_whatsapp BOOLEAN NOT NULL
);

CREATE TABLE Servico (
    servico_id INT AUTO_INCREMENT PRIMARY KEY,
    nome_servico VARCHAR(100) NOT NULL,
    preco DECIMAL(10,2) NOT NULL
);

CREATE TABLE Agendamento (
    agendamento_id INT AUTO_INCREMENT PRIMARY KEY,
    cliente_id INT NOT NULL,
    servico_id INT NOT NULL,
    data_hora DATETIME NOT NULL,
    tipo_agendamento ENUM('avulso','mensal') NOT NULL,
    sinal_pago BOOLEAN NOT NULL,
    FOREIGN KEY (cliente_id) REFERENCES Cliente(cliente_id),
    FOREIGN KEY (servico_id) REFERENCES Servico(servico_id)
);
