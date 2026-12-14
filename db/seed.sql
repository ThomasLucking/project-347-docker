-- Données d'exemple, chargées en dev uniquement
INSERT INTO todos (title, done, due_date, content) VALUES
  ('Tâche d''exemple', false, '2026-12-20', 'Pré-remplie par db/seed.sql'),
  ('Tâche terminée', true, '2026-12-14', 'Visible en dev uniquement');
