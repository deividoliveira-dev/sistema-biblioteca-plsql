--------------------------------------------------------------------------------
-- 03_vw_emprestimos_ativos.sql
-- View dos empréstimos que estão atualmente ativos
--------------------------------------------------------------------------------

CREATE OR REPLACE VIEW vw_emprestimos_ativos AS
SELECT
    e.emprestimo_id,
    l.titulo AS titulo_livro,
    u.nome AS nome_usuario,
    e.data_emprestimo,
    e.data_devolucao_prevista,
    e.status
FROM emprestimos e
JOIN livros l
    ON e.livro_id = l.livro_id
JOIN usuarios u
    ON e.usuario_id = u.usuario_id
WHERE e.status = 'EMPRESTADO'
   OR e.status = 'ATRASADO';