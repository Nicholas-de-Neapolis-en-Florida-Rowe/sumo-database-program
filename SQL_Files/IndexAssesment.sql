EXPLAIN ANALYZE
SELECT
    r.rikishi_id,
    rom.hepburn,
    r.current_rank,
    r.heya,
    r.shusshin,
    r.birth_date,
    r.hatsu,
    r.height_weight,

    (
        SELECT string_agg(h.history_line, E'\n' ORDER BY h.history_line)
        FROM (
            SELECT
                concat(
                    to_char(
                        to_date(b.basho_date::text, 'YYYYMM'),
                        'YYYY-MM'
                    ),
                    ' | ',
                    b.rank,
                    ' | ',
                    b.result,
                    b.achievements,
                    ' | ',
                    b.shikona
                ) AS history_line
            FROM basho b
            WHERE b.rikishi_id = r.rikishi_id
        ) h
    ) AS history

FROM rikishi r
JOIN romanization rom
    ON r.rikishi_id = rom.rikishi_id
WHERE
    rom.naive_hepburn ILIKE 'Yumeno%'
    OR rom.hepburn ILIKE 'Yumeno%'
    OR rom.waapuro ILIKE 'Yumeno%'
ORDER BY r.rikishi_id;



CREATE INDEX naive_hepburn_index
	ON romanization (naive_hepburn);

CREATE INDEX hepburn_index
	ON romanization (hepburn);

CREATE INDEX waapuro_index
	ON romanization (waapuro);



EXPLAIN ANALYZE
SELECT
    r.rikishi_id,
    rom.hepburn,
    r.current_rank,
    r.heya,
    r.shusshin,
    r.birth_date,
    r.hatsu,
    r.height_weight,

    (
        SELECT string_agg(h.history_line, E'\n' ORDER BY h.history_line)
        FROM (
            SELECT
                concat(
                    to_char(
                        to_date(b.basho_date::text, 'YYYYMM'),
                        'YYYY-MM'
                    ),
                    ' | ',
                    b.rank,
                    ' | ',
                    b.result,
                    b.achievements,
                    ' | ',
                    b.shikona
                ) AS history_line
            FROM basho b
            WHERE b.rikishi_id = r.rikishi_id
        ) h
    ) AS history

FROM rikishi r
JOIN romanization rom
    ON r.rikishi_id = rom.rikishi_id
WHERE
    rom.naive_hepburn ILIKE 'Yumeno%'
    OR rom.hepburn ILIKE 'Yumeno%'
    OR rom.waapuro ILIKE 'Yumeno%'
ORDER BY r.rikishi_id;


SET enable_seqscan = off;


EXPLAIN ANALYZE
SELECT
    r.rikishi_id,
    rom.hepburn,
    r.current_rank,
    r.heya,
    r.shusshin,
    r.birth_date,
    r.hatsu,
    r.height_weight,

    (
        SELECT string_agg(h.history_line, E'\n' ORDER BY h.history_line)
        FROM (
            SELECT
                concat(
                    to_char(
                        to_date(b.basho_date::text, 'YYYYMM'),
                        'YYYY-MM'
                    ),
                    ' | ',
                    b.rank,
                    ' | ',
                    b.result,
                    b.achievements,
                    ' | ',
                    b.shikona
                ) AS history_line
            FROM basho b
            WHERE b.rikishi_id = r.rikishi_id
        ) h
    ) AS history

FROM rikishi r
JOIN romanization rom
    ON r.rikishi_id = rom.rikishi_id
WHERE
    rom.naive_hepburn ILIKE 'Yumeno%'
    OR rom.hepburn ILIKE 'Yumeno%'
    OR rom.waapuro ILIKE 'Yumeno%'
ORDER BY r.rikishi_id;

SET enable_seqscan = on;