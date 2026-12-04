Instructions for setting up initial PostgreSQL and Cassandra from csv's.

In pgAdmin 4, create a new database, and create the initial tables.
Either download the setup.sql file or copy the following commands:

-----------------------------------------------------------
```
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
```
-----------------------------------------------------------

Next, download the initial CSVs. 

Once you have downloaded the CSVs, load each CSV into its matching table using the pgAdmin 4 GUI. Navigate to the Tables you created under the object explorer and, for each table, right click and select "Import/Export Data". Select the matching CSV for the matching table, and make sure to enable the "Header" selection under the "Options" menu. You can use the SELECT statements from the end of the setup script to ensure that the tables were properly loaded.


Now, begin creating the Cassandra side of the database using docker desktop and command prompt.

-----------------------------------------------------------
From command prompt, use the following inputs:

```
docker run -d --name sumo-bouts -p 9042:9042 cassandra:latest
```

Run this next command using the filepath to the bouts.csv file you downloaded:

```
docker cp /file/path/bouts.csv sumo-bouts:/tmp/bouts.csv
```

Use the next command to open CQLSH

```
docker exec -it sumo-bouts cqlsh
```

In CQLSH, create the keyspace and following tables:

```
CREATE KEYSPACE bouts WITH replication = {'class': 'SimpleStrategy', 'replication_factor': 1};
```
```
USE bouts;
```

```
CREATE TABLE bouts_by_rikishi (basho int, day int, r1_id int, r1_shikona text, r1_rank text, r1_record text, r2_id int, r2_shikona text, r2_rank text, r2_record text, r1_win int, kimarite text, PRIMARY KEY ((r1_id), basho, day));
```
```
CREATE TABLE bouts_by_basho (basho int, day int, r1_id int, r1_shikona text, r1_rank text, r1_record text, r2_id int, r2_shikona text, r2_rank text, r2_record text, r1_win int, kimarite text, PRIMARY KEY ((basho), day, r1_id));
```

Next, load the tables using the csv you copied to the container:

```
COPY bouts_by_rikishi (basho, day, r1_id, r1_shikona, r1_rank, r1_record, r2_id, r2_shikona, r2_rank, r2_record, r1_win, kimarite) FROM '/tmp/bouts.csv' WITH DELIMITER=',' AND HEADER=TRUE;
```
```
COPY bouts_by_basho (basho, day, r1_id, r1_shikona, r1_rank, r1_record, r2_id, r2_shikona, r2_rank, r2_record, r1_win, kimarite) FROM '/tmp/bouts.csv' WITH DELIMITER=',' AND HEADER=TRUE;
```

Following this step, both the PostgreSQL and Cassandra systems should be ready for use.
