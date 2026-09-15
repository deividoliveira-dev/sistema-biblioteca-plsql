--------------------------------------------------------------------------------
-- 01_pkg_biblioteca_spec.sql
-- Especificação do Package da Biblioteca
--------------------------------------------------------------------------------

CREATE OR REPLACE PACKAGE pkg_biblioteca AS

    PROCEDURE inserir_autor(
        p_nome          VARCHAR2,
        p_nacionalidade VARCHAR2
    );

    FUNCTION buscar_livro(
        p_livro_id IN NUMBER
    ) RETURN VARCHAR2;

    PROCEDURE inserir_livro(
        p_titulo               VARCHAR2,
        p_autor_id             NUMBER,
        p_ano_publicacao       NUMBER,
        p_editora              VARCHAR2,
        p_categoria            VARCHAR2,
        p_quantidade_disponivel NUMBER
    );

    FUNCTION total_livros
    RETURN VARCHAR2;

    PROCEDURE atualizar_nacionalidade(
        p_autor_id      NUMBER,
        p_nacionalidade VARCHAR2
    );

    PROCEDURE inserir_usuario(
        p_nome      VARCHAR2,
        p_cpf       VARCHAR2,
        p_email     VARCHAR2,
        p_telefone  VARCHAR2,
        p_endereco  VARCHAR2
    );

    FUNCTION livros_por_autor(
        p_autor_id NUMBER
    ) RETURN NUMBER;

    PROCEDURE atualizar_quantidade(
        p_livro_id  NUMBER,
        p_quantidade NUMBER
    );

    FUNCTION buscar_usuario(
        p_usuario_id NUMBER
    ) RETURN VARCHAR2;

    PROCEDURE excluir_livro(
        p_livro_id NUMBER
    );

    FUNCTION editora_livro(
        p_livro_id NUMBER
    ) RETURN VARCHAR2;

    PROCEDURE devolver_emprestimo(
        p_emprestimo_id NUMBER
    );

    FUNCTION livros_emprestados(
        p_usuario_id NUMBER
    ) RETURN NUMBER;

    TYPE t_livro_autor IS RECORD (
        titulo     livros.titulo%TYPE,
        nome_autor autores.nome%TYPE
    );

    TYPE t_tabela_livros_autores IS TABLE OF t_livro_autor;

    FUNCTION lista_livros_autores
        RETURN t_tabela_livros_autores PIPELINED;

END pkg_biblioteca;