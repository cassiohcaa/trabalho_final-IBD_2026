-- ============================================================
-- Sistema de Streaming de Vídeos - Criação do banco de dados vazio
-- SGBD: MySQL 8.0
-- ============================================================

DROP DATABASE IF EXISTS streaming_db;
CREATE DATABASE streaming_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE streaming_db;

CREATE TABLE PAIS (
    id_pais  INT AUTO_INCREMENT,
    nome     VARCHAR(80) NOT NULL,
    PRIMARY KEY (id_pais)
);

CREATE TABLE REGIAO (
    id_regiao  INT AUTO_INCREMENT,
    nome       VARCHAR(100) NOT NULL,
    id_pais    INT NOT NULL,
    PRIMARY KEY (id_regiao),
    FOREIGN KEY (id_pais) REFERENCES PAIS(id_pais)
);

CREATE TABLE CLIENTE (
    id_cliente       INT AUTO_INCREMENT,
    nome_completo    VARCHAR(150) NOT NULL,
    email            VARCHAR(150) NOT NULL UNIQUE,
    data_nascimento  DATE NOT NULL,
    data_cadastro    DATE NOT NULL,
    id_regiao        INT NOT NULL,
    PRIMARY KEY (id_cliente),
    FOREIGN KEY (id_regiao) REFERENCES REGIAO(id_regiao)
);

CREATE TABLE PLANO (
    id_plano          INT AUTO_INCREMENT,
    nome              VARCHAR(50) NOT NULL,
    preco_mensal      DECIMAL(8,2) NOT NULL,
    max_dispositivos  INT NOT NULL,
    qualidade_maxima  VARCHAR(10) NOT NULL,
    PRIMARY KEY (id_plano)
);

CREATE TABLE ASSINATURA (
    id_assinatura  INT AUTO_INCREMENT,
    data_inicio    DATE NOT NULL,
    data_termino   DATE NULL,
    id_cliente     INT NOT NULL,
    id_plano       INT NOT NULL,
    PRIMARY KEY (id_assinatura),
    FOREIGN KEY (id_cliente) REFERENCES CLIENTE(id_cliente),
    FOREIGN KEY (id_plano)   REFERENCES PLANO(id_plano)
);

CREATE TABLE GENERO (
    id_genero  INT AUTO_INCREMENT,
    nome       VARCHAR(50) NOT NULL,
    PRIMARY KEY (id_genero)
);

CREATE TABLE ESTUDIO (
    id_estudio  INT AUTO_INCREMENT,
    nome        VARCHAR(120) NOT NULL,
    PRIMARY KEY (id_estudio)
);

CREATE TABLE FILME (
    id_filme                  INT AUTO_INCREMENT,
    titulo                    VARCHAR(200) NOT NULL,
    ano_lancamento            INT NOT NULL,
    duracao_minutos           INT NOT NULL,
    classificacao_indicativa  VARCHAR(10) NOT NULL,
    idioma_original           VARCHAR(50) NOT NULL,
    sinopse                   TEXT,
    id_genero                 INT NOT NULL,
    id_estudio                INT NOT NULL,
    PRIMARY KEY (id_filme),
    FOREIGN KEY (id_genero)  REFERENCES GENERO(id_genero),
    FOREIGN KEY (id_estudio) REFERENCES ESTUDIO(id_estudio)
);

CREATE TABLE DISPONIBILIDADE_FILME (
    id_regiao      INT NOT NULL,
    id_filme       INT NOT NULL,
    data_inclusao  DATE NOT NULL,
    PRIMARY KEY (id_regiao, id_filme),
    FOREIGN KEY (id_regiao) REFERENCES REGIAO(id_regiao),
    FOREIGN KEY (id_filme)  REFERENCES FILME(id_filme)
);

CREATE TABLE FAVORITO (
    id_cliente       INT NOT NULL,
    id_filme         INT NOT NULL,
    data_favoritado  DATETIME NOT NULL,
    PRIMARY KEY (id_cliente, id_filme),
    FOREIGN KEY (id_cliente) REFERENCES CLIENTE(id_cliente),
    FOREIGN KEY (id_filme)   REFERENCES FILME(id_filme)
);

CREATE TABLE AVALIACAO (
    id_cliente      INT NOT NULL,
    id_filme        INT NOT NULL,
    nota            INT NOT NULL CHECK (nota BETWEEN 1 AND 5),
    data_avaliacao  DATETIME NOT NULL,
    PRIMARY KEY (id_cliente, id_filme),
    FOREIGN KEY (id_cliente) REFERENCES CLIENTE(id_cliente),
    FOREIGN KEY (id_filme)   REFERENCES FILME(id_filme)
);

CREATE TABLE SESSAO (
    id_sessao         INT AUTO_INCREMENT,
    data_hora_inicio  DATETIME NOT NULL,
    duracao_minutos   INT NOT NULL,
    dispositivo       VARCHAR(60) NOT NULL,
    qualidade         VARCHAR(10) NOT NULL,
    id_cliente        INT NOT NULL,
    id_filme          INT NOT NULL,
    PRIMARY KEY (id_sessao),
    FOREIGN KEY (id_cliente) REFERENCES CLIENTE(id_cliente),
    FOREIGN KEY (id_filme)   REFERENCES FILME(id_filme)
);
