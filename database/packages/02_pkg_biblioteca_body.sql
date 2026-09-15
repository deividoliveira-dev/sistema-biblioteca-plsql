CREATE OR REPLACE NONEDITIONABLE PACKAGE BODY pkg_biblioteca AS

    PROCEDURE inserir_autor(
        p_nome VARCHAR2,
        p_nacionalidade VARCHAR2
    )
    IS
    BEGIN

        INSERT INTO autores
            (nome, nacionalidade)
        VALUES
            (p_nome, p_nacionalidade);

    END inserir_autor;


-------------------------------------------------------------------------------

    FUNCTION buscar_livro(
        p_livro_id NUMBER
    )
    RETURN VARCHAR2
    IS
        v_titulo VARCHAR2(300);
        v_quantidade NUMBER;
    BEGIN

        SELECT titulo, quantidade_disponivel
        INTO v_titulo, v_quantidade
        FROM livros
        WHERE livro_id = p_livro_id;

        RETURN v_titulo ||
               ' - quantidade disponivel: ' ||
               v_quantidade;

    END buscar_livro;


-------------------------------------------------------------------------------

    PROCEDURE inserir_livro(
        p_titulo VARCHAR2,
        p_autor_id NUMBER,
        p_ano_publicacao NUMBER,
        p_editora VARCHAR2,
        p_categoria VARCHAR2,
        p_quantidade_disponivel NUMBER
    )
    IS
    BEGIN

        INSERT INTO livros
            (
                titulo,
                autor_id,
                ano_publicacao,
                editora,
                categoria,
                quantidade_disponivel
            )
        VALUES
            (
                p_titulo,
                p_autor_id,
                p_ano_publicacao,
                p_editora,
                p_categoria,
                p_quantidade_disponivel
            );

    END inserir_livro;


-------------------------------------------------------------------------------

    FUNCTION total_livros
    RETURN VARCHAR2
    IS
        v_total NUMBER;
    BEGIN

        SELECT COUNT(*)
        INTO v_total
        FROM livros;

        RETURN 'Quantidade total de livros: ' || v_total;

    END total_livros;


-------------------------------------------------------------------------------

    PROCEDURE atualizar_nacionalidade(
        p_autor_id NUMBER,
        p_nacionalidade VARCHAR2
    )
    IS
    BEGIN

        UPDATE autores
        SET nacionalidade = p_nacionalidade
        WHERE autor_id = p_autor_id;

    END atualizar_nacionalidade;


-------------------------------------------------------------------------------

    PROCEDURE inserir_usuario(
        p_nome VARCHAR2,
        p_cpf VARCHAR2,
        p_email VARCHAR2,
        p_telefone VARCHAR2,
        p_endereco VARCHAR2
    )
    IS
    BEGIN

        INSERT INTO usuarios
            (
                nome,
                cpf,
                email,
                telefone,
                endereco
            )
        VALUES
            (
                p_nome,
                p_cpf,
                p_email,
                p_telefone,
                p_endereco
            );

    END inserir_usuario;


-------------------------------------------------------------------------------

    FUNCTION livros_por_autor(
        p_autor_id NUMBER
    )
    RETURN NUMBER
    IS
        v_quantidade NUMBER;
    BEGIN

        SELECT SUM(quantidade_disponivel)
        INTO v_quantidade
        FROM livros
        WHERE autor_id = p_autor_id;

        RETURN v_quantidade;

    END livros_por_autor;


-------------------------------------------------------------------------------

    PROCEDURE atualizar_quantidade(
        p_livro_id NUMBER,
        p_quantidade NUMBER
    )
    IS
        v_titulo VARCHAR2(300);
    BEGIN

        SELECT titulo
        INTO v_titulo
        FROM livros
        WHERE livro_id = p_livro_id;

        UPDATE livros
        SET quantidade_disponivel = p_quantidade
        WHERE livro_id = p_livro_id;

        DBMS_OUTPUT.PUT_LINE(
            'Livro: ' || v_titulo ||
            '. Quantidade atualizada com sucesso!'
        );

    END atualizar_quantidade;


-------------------------------------------------------------------------------

    FUNCTION buscar_usuario(
        p_usuario_id NUMBER
    )
    RETURN VARCHAR2
    IS
        v_nome VARCHAR2(100);
        v_cpf VARCHAR2(20);
        v_email VARCHAR2(100);
        v_telefone VARCHAR2(20);
        v_endereco VARCHAR2(200);
    BEGIN

        SELECT
            nome,
            cpf,
            email,
            telefone,
            endereco
        INTO
            v_nome,
            v_cpf,
            v_email,
            v_telefone,
            v_endereco
        FROM usuarios
        WHERE usuario_id = p_usuario_id;

        RETURN
            'Nome: ' || v_nome ||
            ' | CPF: ' || v_cpf ||
            ' | Email: ' || v_email ||
            ' | Telefone: ' || v_telefone ||
            ' | Endereço: ' || v_endereco;

    END buscar_usuario;


-------------------------------------------------------------------------------

    PROCEDURE excluir_livro(
        p_livro_id NUMBER
    )
    IS
    BEGIN

        DELETE FROM livros
        WHERE livro_id = p_livro_id;

        IF SQL%ROWCOUNT = 1 THEN

            DBMS_OUTPUT.PUT_LINE(
                'Livro excluído com sucesso!'
            );

        ELSE

            DBMS_OUTPUT.PUT_LINE(
                'Livro não encontrado!'
            );

        END IF;

    END excluir_livro;


-------------------------------------------------------------------------------

    FUNCTION editora_livro(
        p_livro_id NUMBER
    )
    RETURN VARCHAR2
    IS
        v_editora VARCHAR2(200);
    BEGIN

        SELECT editora
        INTO v_editora
        FROM livros
        WHERE livro_id = p_livro_id;

        RETURN v_editora;

    END editora_livro;


-------------------------------------------------------------------------------

    PROCEDURE devolver_emprestimo(
        p_emprestimo_id NUMBER
    )
    IS
    BEGIN

        UPDATE emprestimos
        SET
            status = 'devolvido',
            data_devolucao_real = SYSDATE
        WHERE emprestimo_id = p_emprestimo_id;

    END devolver_emprestimo;


-------------------------------------------------------------------------------

    FUNCTION livros_emprestados(
        p_usuario_id NUMBER
    )
    RETURN NUMBER
    IS
        v_total NUMBER;
    BEGIN

        SELECT COUNT(*)
        INTO v_total
        FROM emprestimos
        WHERE usuario_id = p_usuario_id
        AND status <> 'devolvido';

        RETURN v_total;

    END livros_emprestados;


-------------------------------------------------------------------------------

    FUNCTION lista_livros_autores
        RETURN t_tabela_livros_autores PIPELINED
    IS
        v_livro_autor t_livro_autor;
    BEGIN

        FOR r IN (
            SELECT
                l.titulo,
                a.nome AS nome_autor
            FROM livros l
            JOIN autores a
                ON l.autor_id = a.autor_id
        )
        LOOP

            v_livro_autor.titulo := r.titulo;
            v_livro_autor.nome_autor := r.nome_autor;

            PIPE ROW(v_livro_autor);

        END LOOP;

        RETURN;

    END lista_livros_autores;


END pkg_biblioteca;