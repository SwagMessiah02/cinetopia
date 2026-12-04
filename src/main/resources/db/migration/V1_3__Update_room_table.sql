-- Adiciona cinema_id à tabela ROOM sem apagar dados.
-- Tudo roda em uma transação: se algo falhar, nada é alterado.
BEGIN;

ALTER TABLE room ADD COLUMN IF NOT EXISTS cinema_id INTEGER;

-- Preenche o cinema das salas cujas sessões são todas do mesmo cinema
UPDATE room r
SET cinema_id = x.cinema_id
    FROM (
    SELECT s.room_id, MIN(fc.cinema_id) AS cinema_id
    FROM session s
    JOIN tb_film_cinema fc ON fc.tb_film_cinema_id = s.tb_film_cinema_id
    GROUP BY s.room_id
    HAVING COUNT(DISTINCT fc.cinema_id) = 1
) x
WHERE r.room_id = x.room_id
  AND r.cinema_id IS NULL;

-- Salas sem sessão precisam ser preenchidas à mão (ajuste e descomente):
-- UPDATE room SET cinema_id = 1 WHERE room_id = 1;

-- Interrompe se sobrar sala sem cinema ou sessão com sala de outro cinema
DO $$
DECLARE
pendentes TEXT;
BEGIN
SELECT string_agg(DISTINCT s.room_id::TEXT, ', ')
INTO pendentes
FROM session s
         JOIN tb_film_cinema fc ON fc.tb_film_cinema_id = s.tb_film_cinema_id
         JOIN room r ON r.room_id = s.room_id
WHERE r.cinema_id IS DISTINCT FROM fc.cinema_id;

IF pendentes IS NOT NULL THEN
        RAISE EXCEPTION 'Salas com sessões de outro cinema ou de vários cinemas (room_id): %', pendentes;
END IF;

SELECT string_agg(room_id::TEXT, ', ')
INTO pendentes
FROM room
WHERE cinema_id IS NULL;

IF pendentes IS NOT NULL THEN
        RAISE EXCEPTION 'Salas sem cinema (room_id): %', pendentes;
END IF;
END $$;

ALTER TABLE room ALTER COLUMN cinema_id SET NOT NULL;

ALTER TABLE room DROP CONSTRAINT IF EXISTS room_cinema_id_fkey;
ALTER TABLE room ADD CONSTRAINT room_cinema_id_fkey
    FOREIGN KEY (cinema_id) REFERENCES cinema (cine_id) ON DELETE CASCADE;

-- O nome deixa de ser único no sistema e passa a ser único por cinema
ALTER TABLE room DROP CONSTRAINT IF EXISTS room_name_key;
ALTER TABLE room DROP CONSTRAINT IF EXISTS room_cinema_id_name_key;
ALTER TABLE room ADD CONSTRAINT room_cinema_id_name_key UNIQUE (cinema_id, name);

COMMIT;