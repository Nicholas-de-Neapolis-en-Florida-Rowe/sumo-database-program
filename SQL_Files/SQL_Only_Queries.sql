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
    rom.naive_hepburn ILIKE '%search%'
    OR rom.hepburn ILIKE '%search%'
    OR rom.waapuro ILIKE '%search%'
ORDER BY r.rikishi_id;


SELECT a.achievement_type, rom.hepburn
FROM achievements a
JOIN romanization rom
	ON a.rikishi_id = rom.rikishi_id
WHERE a.basho_date = 'yyyymm'
ORDER BY a.achievement_type;


