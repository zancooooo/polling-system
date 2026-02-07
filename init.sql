CREATE TABLE polls_poll (
    id SERIAL PRIMARY KEY,
    question VARCHAR(255) NOT NULL UNIQUE,
    text JSONB NOT NULL 
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    expires_at TIMESTAMPTZ
);



COPY polls_poll (id, question, text,is_active,expires_at)
From '/data/polls.csv'
DELIMITER ','
CSV HEADER;


SELECT setval('polls_poll_id_seq',(SELECT MAX(id)FROM polls_poll));