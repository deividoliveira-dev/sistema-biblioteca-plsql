-------------------------------------------------------------------------------- -- 
01_trg_alerta_estoque_zerado.sql -- 
Exibe um alerta quando o estoque de um livro chega a zero 
--------------------------------------------------------------------------------
 CREATE OR REPLACE TRIGGER trg_alerta_estoque_zerado
 AFTER UPDATE OF quantidade_disponivel ON livros FOR EACH ROW
 WHEN 
( OLD.quantidade_disponivel > 0 AND NEW.quantidade_disponivel = 0 )

 BEGIN DBMS_OUTPUT.PUT_LINE
( 'ALERTA: Estoque do livro ID ' || :NEW.livro_id || ' foi zerado em ' || TO_CHAR(SYSDATE, 'DD/MM/YYYY') ); END;