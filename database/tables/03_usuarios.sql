
CREATE TABLE usuarios (
    usuario_id NUMBER GENERATED ALWAYS AS IDENTITY,
    nome       VARCHAR2(300) NOT NULL,
    cpf        VARCHAR2(14) NOT NULL,
    email      VARCHAR2(100),
    telefone   VARCHAR2(20),
    endereco   VARCHAR2(1000),

    CONSTRAINT pk_usuarios PRIMARY KEY (usuario_id),
    CONSTRAINT uk_usuarios_cpf UNIQUE (cpf),
    CONSTRAINT uk_usuarios_email UNIQUE (email)
);