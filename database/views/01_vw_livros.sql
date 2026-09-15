--------------------------------------------------------------------------------
-- 01_vw_livros.sql
-- View para consulta das editoras dos livros
--------------------------------------------------------------------------------

CREATE OR REPLACE VIEW vw_livros AS
SELECT editora
FROM livros;