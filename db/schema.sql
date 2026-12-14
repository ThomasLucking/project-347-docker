-- Exécuté par PostgreSQL à la première initialisation de la base
CREATE TABLE todos (
  id       integer GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
  title    text    NOT NULL,
  done     boolean NOT NULL DEFAULT false,
  due_date date,
  content  text
);

-- Rôle utilisé par PostgREST pour les requêtes sans authentification
CREATE ROLE web_anon NOLOGIN;
GRANT USAGE ON SCHEMA public TO web_anon;
GRANT SELECT, INSERT, UPDATE, DELETE ON todos TO web_anon;
