--------------------------------------------------------------------------------
-- 04_emprestimos.sql
-- Tabela responsável pelo controle de empréstimos da biblioteca
--------------------------------------------------------------------------------

CREATE TABLE emprestimos (
    emprestimo_id NUMBER GENERATED ALWAYS AS IDENTITY,
    livro_id NUMBER NOT NULL,
    usuario_id NUMBER NOT NULL,
    data_emprestimo DATE,
    data_devolucao_prevista DATE,
    data_devolucao_real DATE,
    multa NUMBER(10,2),
    status VARCHAR2(20),

    CONSTRAINT pk_emprestimos
        PRIMARY KEY (emprestimo_id),

    CONSTRAINT fk_livro
        FOREIGN KEY (livro_id)
        REFERENCES livros (livro_id),

    CONSTRAINT fk_usuario
        FOREIGN KEY (usuario_id)
        REFERENCES usuarios (usuario_id)
);