CREATE DATABASE focinho_e_bico_vet;
USE focinho_e_bico_vet;


CREATE TABLE tutor (
    idTutor INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    telefone VARCHAR(15),
    email VARCHAR(100) UNIQUE NOT NULL,
    endereco VARCHAR(255) NOT NULL
);


CREATE TABLE animal (
    idAnimal INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    especie VARCHAR(50) NOT NULL,
    raca VARCHAR(50),
    data_nascimento DATE,
    sexo ENUM('M', 'F') NOT NULL,
    porte ENUM('Pequeno', 'Médio', 'Grande') NOT NULL,
    idTutor INT,
    FOREIGN KEY (idTutor) REFERENCES tutor(idTutor)
);


CREATE TABLE veterinario (
    idVeterinario INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(150) NOT NULL,
    CRMV VARCHAR(20) UNIQUE NOT NULL,
    telefone VARCHAR(15),
    email VARCHAR(100)
);


CREATE TABLE consulta (
    idConsulta INT AUTO_INCREMENT PRIMARY KEY,
    data_consulta DATETIME NOT NULL,
    diagnostico TEXT,
    observacoes TEXT,
    custo_aplicado DECIMAL(10,2),
    idAnimal INT NOT NULL,
    idVeterinario INT NOT NULL,
    FOREIGN KEY (idAnimal) REFERENCES animal(idAnimal),
    FOREIGN KEY (idVeterinario) REFERENCES veterinario(idVeterinario)
);


CREATE TABLE prescricao (
    idPrescricao INT AUTO_INCREMENT PRIMARY KEY,
    medicamento VARCHAR(100) NOT NULL,
    via_administracao ENUM('Oral','Tópica','Injetável') NOT NULL,
    dosagem VARCHAR(50) NOT NULL,
    instrucoes TEXT,
    idConsulta INT,
    FOREIGN KEY (idConsulta) REFERENCES consulta(idConsulta)
);


CREATE TABLE especialidade (
    idEspecialidade INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL
);


CREATE TABLE agendamento (
    idAgendamento INT AUTO_INCREMENT PRIMARY KEY,
    data_hora DATETIME NOT NULL,
    status ENUM('Pendente', 'Confirmado', 'Cancelado') NOT NULL,
    observacoes TEXT,
    idAnimal INT NOT NULL,
    idVeterinario INT NOT NULL,
    FOREIGN KEY (idAnimal) REFERENCES animal(idAnimal),
    FOREIGN KEY (idVeterinario) REFERENCES veterinario(idVeterinario)
);


CREATE TABLE procedimento (
    idProcedimento INT AUTO_INCREMENT PRIMARY KEY,
    tipo VARCHAR(100) NOT NULL,
    descricao TEXT,
    duracao INT,
    valor DECIMAL(10,2) NOT NULL,
    idConsulta INT NOT NULL,
    FOREIGN KEY (idConsulta) REFERENCES consulta(idConsulta)
);


CREATE TABLE fatura (
    idFatura INT AUTO_INCREMENT PRIMARY KEY,
    data_emissao DATETIME NOT NULL,
    valor_total DECIMAL(10,2) NOT NULL,
    idTutor INT NOT NULL,
    FOREIGN KEY (idTutor) REFERENCES tutor(idTutor)
);


CREATE TABLE pagamento (
    idPagamento INT AUTO_INCREMENT PRIMARY KEY,
    data_pagamento DATETIME NOT NULL,
    valor DECIMAL(10,2) NOT NULL,
    tipo ENUM('Dinheiro','Cartao','Pix') NOT NULL,
    idFatura INT NOT NULL,
    FOREIGN KEY (idFatura) REFERENCES fatura(idFatura)
);


CREATE TABLE vacina (
    idVacina INT AUTO_INCREMENT PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    intervalo_dias INT NOT NULL
);


CREATE TABLE aplicacao_vacina (
    idAplicacaoVacina INT AUTO_INCREMENT PRIMARY KEY,
    data_aplicacao DATETIME NOT NULL,
    dose_reforco DATETIME,
    proxima_dose DATETIME,
    idVacina INT NOT NULL,
    idAnimal INT NOT NULL,
    idVeterinario INT NOT NULL,
    FOREIGN KEY (idVacina) REFERENCES vacina(idVacina),
    FOREIGN KEY (idAnimal) REFERENCES animal(idAnimal),
    FOREIGN KEY (idVeterinario) REFERENCES veterinario(idVeterinario)
);

INSERT INTO tutor (nome, telefone, email, endereco) VALUES
('Neil Lopes', '11999990001', 'neil@email.com', 'Rua A, 123'),
('Maria Julia', '11988880002', 'maria@email.com', 'Rua B, 456'),
('Carlos Silva', '11977770003', 'carlos@email.com', 'Rua C, 789'),
('Fernanda Lima', '11966660004', 'fernanda@email.com', 'Rua D, 321'),
('João Pedro', '11955550005', 'joao@email.com', 'Rua E, 654');

INSERT INTO animal (nome, especie, raca, data_nascimento, sexo, porte, idTutor) VALUES
('Rex', 'Cachorro', 'Labrador', '2020-01-10', 'M', 'Grande', 1),
('Mimi', 'Gato', 'Siames', '2019-05-12', 'F', 'Pequeno', 2),
('Toby', 'Cachorro', 'Bulldog', '2018-03-15', 'M', 'Médio', 3),
('Luna', 'Gato', 'Persa', '2021-07-22', 'F', 'Pequeno', 4),
('Max', 'Cachorro', 'Vira-lata', '2017-11-30', 'M', 'Grande', 5);

INSERT INTO veterinario (nome, CRMV, telefone, email) VALUES
('Dr. Ricardo', 'CRMV12345', '11911112222', 'ricardo@vet.com'),
('Dra. Ana', 'CRMV23456', '11922223333', NULL),
('Dr. Paulo', 'CRMV34567', NULL, 'paulo@vet.com'),
('Dra. Mariana', 'CRMV45678', '11944445555', 'mariana@vet.com'),
('Dr. João', 'CRMV56789', '11955556666', NULL);

INSERT INTO consulta (data_consulta, diagnostico, observacoes, custo_aplicado, idAnimal, idVeterinario) VALUES
(NOW(), 'Gripe canina', 'Tomar cuidado com temperatura', 200, 1, 1),
(NOW(), 'Vacinação felina', 'Dose reforço', 100, 2, 2),
(NOW(), 'Dermatite', 'Hidratar pele', 150, 3, 3),
(NOW(), 'Check-up geral', 'Atenção à dieta', 120, 4, 4),
(NOW(), NULL, 'Em observação', 80, 5, 5);

INSERT INTO prescricao (medicamento, via_administracao, dosagem, instrucoes, idConsulta) VALUES
('Remédio A', 'Oral', '1x/dia', 'Comer após o alimento', 1),
('Remédio B', 'Tópica', '2x/dia', 'Aplicar na pele', 2),
('Remédio C', 'Injetável', '1x/dia', 'Aplicar no consultório', 3),
('Remédio D', 'Oral', '3x/dia', 'Evitar banho', 4),
('Remédio E', 'Tópica', '2x/dia', 'Usar pomada', 5);

INSERT INTO agendamento (data_hora, status, observacoes, idAnimal, idVeterinario) VALUES
(NOW(), 'Pendente', NULL, 1, 1),
(NOW(), 'Confirmado', 'Cliente pediu urgência', 2, 2),
(NOW(), 'Cancelado', NULL, 3, 3),
(NOW(), 'Confirmado', NULL, 4, 4),
(NOW(), 'Pendente', 'Aguardando tutor', 5, 5);

INSERT INTO procedimento (tipo, descricao, duracao, valor, idConsulta) VALUES
('Cirurgia', 'Remoção de tumor', 90, 500.00, 1),
('Exame', 'Hemograma completo', 20, 120.00, 2),
('Vacinação', 'Vacina antirrábica', 15, 100.00, 3),
('Exame', 'Raio-X completo', 25, 200.00, 4),
('Limpeza dentária', 'Profilaxia oral', 45, 180.00, 5);

INSERT INTO fatura (data_emissao, valor_total, idTutor) VALUES
(NOW(), 500.00, 1),
(NOW(), 150.00, 2),
(NOW(), 100.00, 3),
(NOW(), 120.00, 4),
(NOW(), 200.00, 5);

INSERT INTO vacina (nome, intervalo_dias) VALUES
('Raiva', 365),
('Gripe', 180);

INSERT INTO aplicacao_vacina (data_aplicacao, dose_reforco, proxima_dose, idVacina, idAnimal, idVeterinario) VALUES
(NOW(), DATE_ADD(NOW(), INTERVAL 30 DAY), DATE_ADD(NOW(), INTERVAL 365 DAY), 1, 1, 1),
(NOW(), DATE_ADD(NOW(), INTERVAL 30 DAY), DATE_ADD(NOW(), INTERVAL 180 DAY), 2, 2, 2);