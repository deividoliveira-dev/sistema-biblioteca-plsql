# 📚 Sistema de Biblioteca — Oracle SQL e PL/SQL

Projeto de banco de dados desenvolvido para estudo e demonstração de conhecimentos em **Oracle SQL e PL/SQL**, simulando o gerenciamento de uma biblioteca.

O projeto utiliza tabelas relacionais, chaves primárias e estrangeiras, views, triggers e package PL/SQL para organização e manipulação dos dados.

---

## 🛠️ Tecnologias utilizadas

- Oracle Database
- Oracle SQL
- PL/SQL
- SQL Developer
- Git
- GitHub

---

## 📂 Estrutura do projeto

```text
biblioteca-oracle-plsql/
│
├── tabelas/
│   ├── 01_autores.sql
│   ├── 02_livros.sql
│   ├── 03_usuarios.sql
│   └── 04_emprestimos.sql
│
├── views/
│   ├── 01_vw_livros.sql
│   ├── 02_vw_usuarios.sql
│   └── 03_vw_emprestimos_ativos.sql
│
├── triggers/
│   ├── 01_trg_alerta_estoque_zerado.sql
│   └── 02_verificar_disponibilidade.sql
│
├── sequences/
│
├── packages/
│   ├── 01_pkg_biblioteca_spec.sql
│   └── 02_pkg_biblioteca_body.sql
│
└── README.md