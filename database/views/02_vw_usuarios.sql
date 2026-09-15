--------------------------------------------------------------------------------
-- 02_vw_usuarios.sql
-- View para consulta dos usuários da biblioteca
--------------------------------------------------------------------------------

CREATE OR REPLACE VIEW vw_usuarios AS
SELECT
    usuario_id,
    nome,
    email,
    telefone
FROM usuarios;