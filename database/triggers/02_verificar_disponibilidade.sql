-------------------------------------------------------------------------------- -- 
02_verificar_disponibilidade.sql -- Verifica se existe estoque disponível antes de registrar um empréstimo 
-------------------------------------------------------------------------------- 
CREATE OR REPLACE TRIGGER verificar_disponibilidade 
BEFORE INSERT ON emprestimos FOR EACH ROW DECLARE v_quantidade livros.quantidade_disponivel%TYPE;

 BEGIN SELECT quantidade_disponivel INTO v_quantidade 
 FROM livros
 WHERE livro_id = :NEW.livro_id; IF v_quantidade <= 0 THEN RAISE_APPLICATION_ERROR( -20001, 'Livro não disponível para empréstimo!' ); 
 END IF; 
 END;