-- 1. Tabela Unificada de Usuários (Pacientes, Médicos e Administradores)
CREATE TABLE usuarios (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100) NOT NULL,
    usuario VARCHAR(100) UNIQUE NOT NULL,
    email VARCHAR(150) UNIQUE,
    senha VARCHAR(255) NOT NULL,
    tipo VARCHAR(50) DEFAULT 'paciente',
    cpf VARCHAR(20),
    sus VARCHAR(30),
    especialidade VARCHAR(100),
    crm VARCHAR(20),
    criado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 2. Tabela de Registros de Métricas Relacionais
CREATE TABLE metricas_usuario (
    id SERIAL PRIMARY KEY,
    usuario_id INT REFERENCES usuarios(id) ON DELETE CASCADE,
    status VARCHAR(50),
    batimento VARCHAR(20),
    pressao VARCHAR(20),
    registrado_em TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- 3. Tabela de Pesquisas e Feedbacks
CREATE TABLE pesquisas (
    id SERIAL PRIMARY KEY,
    nome VARCHAR(100) DEFAULT 'Anônimo',
    positivo TEXT NOT NULL,
    negativo TEXT NOT NULL,
    sugestões TEXT,
    data TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

SELECT * FROM usuarios;
SELECT * FROM metricas_usuario;
SELECT * FROM pesquisas;

