CREATE TABLE IF NOT EXISTS rikishi (
	rikishi_id INT,
	current_rank VARCHAR(8),
	base_romanization VARCHAR(20),
	heya VARCHAR(20),
	shusshin VARCHAR(20),
	birth_date VARCHAR(20),
	hatsu VARCHAR(20),
	height_weight VARCHAR(20),
	PRIMARY KEY (rikishi_id)
);

CREATE TABLE IF NOT EXISTS romanization (
	rikishi_id INT REFERENCES rikishi(rikishi_id),
	iteration INT,
	base_romanization VARCHAR(20),
	naive_hepburn VARCHAR(20),
	hepburn VARCHAR(20),
	waapuro VARCHAR(20),
	PRIMARY KEY (rikishi_id, iteration)
);

CREATE TABLE IF NOT EXISTS basho (
	rikishi_id INT REFERENCES rikishi(rikishi_id),
	basho_date INT,
	rank VARCHAR (20),
	shikona VARCHAR(20),
	result VARCHAR(8),
	achievements VARCHAR(8),
	PRIMARY KEY (rikishi_id, basho_date)
);

CREATE TABLE IF NOT EXISTS achievements (
	basho_date INT,
	achievement_type VARCHAR(2),
	rikishi_id INT REFERENCES rikishi(rikishi_id),
	PRIMARY KEY (basho_date, achievement_type, rikishi_id)
);

SELECT * FROM rikishi;
SELECT * FROM romanization;
SELECT * FROM basho;
SELECT * FROM achievements;



