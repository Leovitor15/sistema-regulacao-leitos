--// Desenvolvedor: Leo Vitor Costa Pereira

--// Criacao do banco de dados

CREATE DATABASE IF NOT EXISTS sistema_regulacao_leitos CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE sistema_regulacao_leitos,

--//===============
--// 1 Tabela: usuarios
--//===============

CREATE TABLE usuarios (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(255) NOT
    email VARCHAR(150) UNIQUE NOT NULL,
    senha_hash VARCHAR(255) NOT NULL,
    perfil ENUM ('operador', 'gerente', 'admin') DEFAULT 'operador',
    status_ativo BOOLEAN DEFAULT TRUE,
    data_criacao DATETIME DEFAULT CURRENT_TIMESTAMP,
    ultimo_login DATETIME,
    INDEX idx_email (email),
    INDEX idx_perfil (perfil)
) ENGINE=InnoDB;

--// ==============
--// 2 Tabela: Hospitais
--// ===============

CREATE TABLE hospitais (
    íd INT PRIMARY KEY AUTO_INCREMENT,
    nome VARCHAR(255) NOT NULL UNIQUE.
    cidade VARCHAR(100) NOT NULL,
    endereco VARCHAR(255) NOT NULL,
    latitude DECIMAL(9,6),
    longetude DECIMAL(9,6),
    foto VARCHARP(255),

    -- Telefone
    telefone_central VARCHAR(20),
    telefone_central VARCHAR(20),
    email_central VARCHAR (255),

    -- leitos
    total_leitos_uti INT DEFAULT 0,
    total_leitos_semi_intensivo INT DEFAULT 0,
    total_leitos_isolamento INT DEFAULT 0,
    total_leitos_observacao INT DEFAULT 0,

    -- especialidades
    tem_cardiologia BOOLEAN DEFAULT FALSE,
    tem_neurologia BOOLEAN DEFAULT FALSE,
    tem_pediatria BOOLEAN DEFAULT FALSE.
    tem_ortopedia BOOLEAN DEFAULT FALSE,
    tem_urologia BOOLEAN DEFAULT FALSE,
    tem_cti BOOLEAN DEFAULT FALSE,

    -- Convenio Unimed
    aceita_unimed BOOLEAN DEFAULT FALSE,

    -- status

    status_credenciado BOOLEAN DEFAULT TRUE,
    data_criacao DATETIME DEFAULT CURRENT_TIMESTAMP,

    -- indices para performance 
        INDEX  idx_cidade (cidade),
        INDEX  idx_status (status_credenciado),
        INDEX  idx_coordenadas (latitude, longetude),
        FULLTEX idx_nome (nome)
) ENGINE=InnoDB;