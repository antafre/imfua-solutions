CREATE TABLE IF NOT EXISTS notes(id serial primary key, body text);
INSERT INTO notes(body) VALUES ('hello from Dockerfile init');
