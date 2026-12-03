--
-- PostgreSQL database dump
--

\restrict ljLoAobGsmeujNfGA1WnxfrkL9LCiSkHbWmtUaDWSlsBLdAWY2aLbvkWjjDEers

-- Dumped from database version 18.6
-- Dumped by pg_dump version 18.6

SET statement_timeout = 0;
SET lock_timeout = 0;
SET idle_in_transaction_session_timeout = 0;
SET transaction_timeout = 0;
SET client_encoding = 'UTF8';
SET standard_conforming_strings = on;
SELECT pg_catalog.set_config('search_path', '', false);
SET check_function_bodies = false;
SET xmloption = content;
SET client_min_messages = warning;
SET row_security = off;

SET default_tablespace = '';

SET default_table_access_method = heap;

--
-- Name: achievements; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.achievements (
    basho_date integer NOT NULL,
    achievement_type "char" NOT NULL,
    rikishi_id integer NOT NULL
);


ALTER TABLE public.achievements OWNER TO postgres;

--
-- Name: basho; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.basho (
    rikishi_id integer NOT NULL,
    basho_date integer NOT NULL,
    rank character varying(6),
    shikona character varying(20),
    result character varying(6),
    achievements character varying(3)
);


ALTER TABLE public.basho OWNER TO postgres;

--
-- Name: rikishi; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.rikishi (
    rikishi_id integer NOT NULL,
    current_rank character varying(6),
    base_romanization character varying(20),
    heya character varying(20),
    shusshin character varying(20),
    birth_date character varying(20),
    hatsu character varying(20),
    height_weight character varying(20)
);


ALTER TABLE public.rikishi OWNER TO postgres;

--
-- Name: romanization; Type: TABLE; Schema: public; Owner: postgres
--

CREATE TABLE public.romanization (
    rikishi_id integer NOT NULL,
    iteration integer NOT NULL,
    base_romanization character varying(20),
    naive_hepburn character varying(20),
    hepburn character varying(20),
    waapuro character varying(20)
);


ALTER TABLE public.romanization OWNER TO postgres;

--
-- Data for Name: achievements; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.achievements (basho_date, achievement_type, rikishi_id) FROM stdin;
202609	K	7
202609	K	15
202607	G	5
202607	S	7
202607	K	6
202607	K	12
202607	K	11
202609	Y	1
202609	Y	53
202609	Y	120
202609	Y	264
202609	Y	387
202609	Y	584
202607	Y	5
202607	Y	42
202607	Y	72
202607	Y	85
202607	Y	195
202607	Y	361
202609	J	5
202609	J	7
202609	D	63
202609	D	66
202607	D	3
202607	D	6
202607	D	41
202607	D	52
202607	D	38
202607	D	61
202607	D	77
202607	D	87
202607	D	95
202607	D	100
202607	D	117
202607	D	103
\.


--
-- Data for Name: basho; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.basho (rikishi_id, basho_date, rank, shikona, result, achievements) FROM stdin;
477	202607	Jk18e	Ogawa	5-2	\N
361	202607	Jk16w	Kakizoe	7-0	Y
409	202607	Jk14e	Kiboho	6-1	\N
463	202607	Jk11e	Chiyoaoi	5-2	\N
572	202607	Jk9w	Kotoishida	2-5	\N
563	202607	Jk8e	Usagifuji	3-4	\N
454	202607	Jk5w	Azumanami	5-2	\N
556	202607	Jk3w	Chiyooume	3-4	\N
482	202607	Jk1w	Aratobi	4-3	\N
546	202607	Jd98w	Kototerao	3-4	\N
545	202607	Jd98e	Ryugi	3-4	\N
381	202607	Jd94e	Naniwamusashi	6-1	\N
543	202607	Jd92e	Daishisho	3-4	\N
436	202607	Jd89w	Daibasho	5-2	\N
537	202607	Jd87e	Chiyokozan	3-4	\N
450	202607	Jd84w	Daisho	4-3	\N
532	202607	Jd82e	Yamauchi	3-4	\N
428	202607	Jd81e	Hanenoyama	5-2	\N
531	202607	Jd77w	Kaigyokusei	3-4	\N
439	202607	Jd75w	Komanofuji	4-3	\N
417	202607	Jd74e	Chiyotsurugi	5-2	\N
526	202607	Jd72e	Chiyofuku	3-4	\N
524	202607	Jd69w	Toranomaru	3-4	\N
426	202607	Jd68e	Hokutoshin	4-3	\N
403	202607	Jd66e	Soedayama	5-2	\N
337	202607	Jd63w	Nojima	6-1	\N
421	202607	Jd62e	Wakahizen	4-3	\N
419	202607	Jd60e	Dewanosora	4-3	\N
505	202607	Jd57e	Shibuya	3-4	\N
503	202607	Jd55w	Hidano	3-4	\N
406	202607	Jd53e	Kazeoka	4-3	\N
402	202607	Jd51w	Reonmaru	4-3	\N
507	202607	Jd49w	Sonoshun	2-5	\N
375	202607	Jd47w	Buomaru	5-2	\N
494	202607	Jd45e	Azuma	3-4	\N
393	202607	Jd43w	Datenoumi	4-3	\N
385	202607	Jd41w	Harimao	4-3	\N
498	202607	Jd39e	Matsugashima	2-5	\N
487	202607	Jd37e	Kato	3-4	\N
608	202607	Jd35e	Asashorei	2-5	\N
287	202607	Jd33w	Wakaterumoto	6-1	\N
369	202607	Jd31e	Iinoryu	4-3	\N
489	202607	Jd29e	Ideno	2-5	\N
366	202607	Jd27w	Asasubaru	4-3	\N
466	202607	Jd25e	Kosei	3-4	\N
326	202607	Jd23e	Satsumasho	5-2	\N
352	202607	Jd21e	Anryukai	4-3	\N
264	202607	Jd19w	Kobayashi	6-1	\N
453	202607	Jd17w	Onbashira	3-4	\N
310	202607	Jd15w	Takaarashi	5-2	\N
306	202607	Jd13e	Shinyashiki	5-2	\N
333	202607	Jd10e	Keiga	4-3	\N
324	202607	Jd7w	Dewanojo	4-3	\N
195	202607	Jd6e	Hakugetsuro	7-0	Y
294	202607	Jd4w	Shunta	5-2	\N
316	202607	Jd2w	Hatooka	4-3	\N
285	202607	Sd80TD	Sawada	5-2	\N
309	202607	Sd78w	Asasorai	4-3	\N
224	202607	Sd76w	Aron	6-1	\N
299	202607	Sd73w	Daishimatsu	4-3	\N
296	202607	Sd72w	Sekimoto	4-3	\N
215	202607	Sd70w	Miyanokaze	6-1	\N
372	202607	Sd70e	Najima	3-4	\N
359	202607	Sd67e	Kanryu	3-4	\N
258	202607	Sd64w	Suzunofuji	5-2	\N
253	202607	Sd62e	Sekishoryu	5-2	\N
249	202607	Sd59w	Kaishinmaru	5-2	\N
273	202607	Sd59e	Takashoki	4-3	\N
245	202607	Sd57e	Akinoyama	5-2	\N
351	202607	Sd54w	Akatora	2-5	\N
191	202607	Sd52w	Kanpuzan	6-1	\N
259	202607	Sd51e	Teraosho	4-3	\N
183	202607	Sd48w	Imamura	6-1	\N
248	202607	Sd47e	Fujinoshin	4-3	\N
313	202607	Sd45e	Tsugaruumi	3-4	\N
242	202607	Sd42w	Tokazan	4-3	\N
329	202607	Sd41e	Amakaze	2-5	\N
239	202607	Sd39e	Tosamidori	4-3	\N
236	202607	Sd36e	Hakuonada	4-3	\N
207	202607	Sd34e	Kawamura	5-2	\N
163	202607	Sd32w	Kotetsu	6-1	\N
222	202607	Sd30w	Akiyoshi	4-3	\N
198	202607	Sd27e	Araoyama	5-2	\N
194	202607	Sd26e	Shosei	5-2	\N
298	202607	Sd24e	Tokinohira	2-5	\N
213	202607	Sd22e	Yamato	4-3	\N
252	202607	Sd20e	Awanoumi	3-4	\N
246	202607	Sd18e	Shironoryu	3-4	\N
176	202607	Sd16e	Kazemitsuki	5-2	\N
199	202607	Sd14e	Asakoki	4-3	\N
193	202607	Sd12w	Marusho	4-3	\N
251	202607	Sd9w	Fujiazuma	2-5	\N
162	202607	Sd9e	Kitaharima	5-2	\N
129	202607	Sd6e	Mienofuji	6-1	\N
177	202607	Sd5e	Kototaiko	4-3	\N
154	202607	Sd2e	Aratakayama	5-2	\N
211	202607	Ms60e	Oginohama	3-4	\N
117	202607	Ms56w	Hananoumi	6-1	D
146	202607	Ms54e	Yonezawaryu	5-2	\N
141	202607	Ms51w	Anosho	5-2	\N
136	202607	Ms49w	Shimazuumi	5-2	\N
148	202607	Ms48e	Nishiomoto	4-3	\N
185	202607	Ms46e	Rinko	3-4	\N
128	202607	Ms44e	Kaisho	5-2	\N
192	202607	Ms41w	Seigo	2-5	\N
100	202607	Ms41e	Mita	6-1	D
130	202607	Ms37w	Kaishin	4-3	\N
127	202607	Ms36e	Awanokuni	4-3	\N
124	202607	Ms33w	Kaigo	4-3	\N
107	202607	Ms31w	Koseiryu	5-2	\N
87	202607	Ms30e	Fudoho	6-1	D
113	202607	Ms27w	Nihonyanagi	4-3	\N
105	202607	Ms26e	Omori	5-2	\N
134	202607	Ms24e	Mikazuchiyama	3-4	\N
123	202607	Ms21w	Kaki	3-4	\N
139	202607	Ms19w	Daimasakari	2-5	\N
92	202607	Ms18e	Toshunryu	5-2	\N
86	202607	Ms15w	Daiyusho	5-2	\N
91	202607	Ms13w	Tsushimanada	4-3	\N
79	202607	Ms11w	Fujisodai	5-2	\N
102	202607	Ms10e	Otsuji	3-4	\N
78	202607	Ms7e	Ikarigata	4-3	\N
75	202607	Ms4w	Daikisho	4-3	\N
61	202607	Ms3w	Nabatame	6-1	D
62	202607	Ms1e	Tanji	4-3	\N
69	202607	J14e	Tochitaikai	7-8	\N
52	202607	J13e	Arashifuji	11-4	D
66	202607	J12w	Kayo	7-8	\N
64	202607	J10e	Hitoshi	6-9	\N
54	202607	J9e	Shirokuma	9-6	\N
55	202607	J8e	Midorifuji	8-7	\N
47	202607	J7e	Tamawashi	9-6	\N
42	202607	J6e	Shonannoumi	11-4	Y
53	202607	J5e	Kitanowaka	7-8	\N
56	202607	J4e	Tomokaze	5-10	\N
41	202607	J4w	Toshinofuji	11-4	D
39	202607	J2e	Tokihayate	10-5	\N
38	202607	J1e	Asasuiryu	11-4	D
34	202607	M16w	Asakoryu	9-6	\N
45	202607	M16e	Daiseizan	6-9	\N
27	202607	M14w	Shishi	10-5	\N
24	202607	M13w	Takerufuji	10-5	\N
35	202607	M12w	Abi	7-8	\N
33	202607	M12e	Asahakuryu	7-8	\N
40	202607	M11e	Wakanosho	5-2-8	\N
20	202607	M10e	Asanoyama	9-6	\N
17	202607	M9e	Fujiryoga	10-5	\N
12	202607	M7w	Takayasu	11-4	K
22	202607	M6w	Fujiseiun	7-8	\N
19	202607	M5w	Oshoma	7-8	\N
21	202607	M4w	Ichiyamamoto	6-9	\N
8	202607	M3w	Hakunofuji	9-6	\N
5	202607	S2w	Aonishiki	12-3	YG
10	202607	S1w	Kotoshoho	6-9	\N
6	202607	S1e	Atamifuji	12-3	DK
4	202607	O1w	Kotozakura	8-7	\N
3	202607	O1e	Kirishima	12-3	D
13	202607	K1e	Yoshinofuji	6-9	\N
2	202607	Y1e	Hoshoryu	7-7-1	\N
516	202607	Jk19w	Dewanowaka	4-3	\N
481	202607	Jk19e	Ibata	5-2	\N
509	202607	Jk16e	Kakuho	4-3	\N
464	202607	Jk12w	Shimabukuro	5-2	\N
500	202607	Jk11w	Sachinoyama	4-3	\N
460	202607	Jk9e	Miyafuji	5-2	\N
557	202607	Jk6w	Azumayama	3-4	\N
449	202607	Jk5e	Fukushoryu	5-2	\N
566	202607	Jk2w	Akenoyama	2-5	\N
479	202607	Jd99w	Tomimaru	4-3	\N
445	202607	Jd96w	Takatairiku	5-2	\N
470	202607	Jd95w	Koga	4-3	\N
554	202607	Jd92w	Bakukoshin	2-5	\N
437	202607	Jd90e	Sato	5-2	\N
371	202607	Jd88w	Asahabataki	6-1	\N
365	202607	Jd85w	Oatari	6-1	\N
448	202607	Jd83w	Daishoheki	4-3	\N
358	202607	Jd79w	Goto	6-1	\N
442	202607	Jd78w	Genbumaru	4-3	\N
422	202607	Jd76w	Soseizan	5-2	\N
438	202607	Jd75e	Kaiso	4-3	\N
433	202607	Jd73e	Datenomori	4-3	\N
525	202607	Jd71e	Hokutonada	3-4	\N
429	202607	Jd69e	Tsurunoumi	4-3	\N
342	202607	Jd67e	Ryusei	6-1	\N
400	202607	Jd65e	Boshuyama	5-2	\N
517	202607	Jd63e	Kido	3-4	\N
395	202607	Jd61e	Hamadayama	5-2	\N
523	202607	Jd58e	Kokuryunami	2-5	\N
414	202607	Jd56w	Sawayaka	4-3	\N
389	202607	Jd54w	Asarikimaru	5-2	\N
405	202607	Jd52w	Aoifuji	4-3	\N
401	202607	Jd50w	Kakusho	4-3	\N
380	202607	Jd48e	Tosashimizu	5-2	\N
495	202607	Jd46e	Hokutoizumi	3-4	\N
394	202607	Jd44e	Kikushoki	4-3	\N
362	202607	Jd42e	Ryutsukasa	5-2	\N
491	202607	Jd40w	Yamane	3-4	\N
297	202607	Jd38e	Nakazawa	6-1	\N
349	202607	Jd36e	Daigozakura	5-2	\N
492	202607	Jd34w	Tochigidake	2-5	\N
376	202607	Jd32e	Katsunofuji	4-3	\N
473	202607	Jd30w	Daitensho	3-4	\N
276	202607	Jd28e	Tsukioka	6-1	\N
484	202607	Jd26e	Kikuchi	2-5	\N
465	202607	Jd24w	Kirinohana	3-4	\N
321	202607	Jd22e	Mihamaumi	5-2	\N
350	202607	Jd20w	Shimanishiki	4-3	\N
346	202607	Jd18w	Hokutoshu	4-3	\N
341	202607	Jd16e	Kazekodai	4-3	\N
443	202607	Jd13w	Soga	3-4	\N
434	202607	Jd11e	Ojiyama	3-4	\N
423	202607	Jd9w	Tochiaoi	3-4	\N
327	202607	Jd8w	Ikazuchiarashi	4-3	\N
420	202607	Jd5w	Wakazakura	3-4	\N
446	202607	Jd3w	Fukuazuma	2-5	\N
288	202607	Jd1w	Kitanosho	5-2	\N
311	202607	Sd79w	Tsugunohana	4-3	\N
307	202607	Sd77w	Tokiryu	4-3	\N
281	202607	Sd76e	Kojikara	5-2	\N
280	202607	Sd75e	Kiyonoyama	5-2	\N
383	202607	Sd72e	Ikazuchishu	3-4	\N
289	202607	Sd68w	Sunasaka	4-3	\N
265	202607	Sd68e	Kotakiyama	5-2	\N
355	202607	Sd65w	Hakuryu	3-4	\N
204	202607	Sd64e	Zuitenryu	6-1	\N
387	202607	Sd62w	Amane	2-5	\N
377	202607	Sd61e	Taranami	2-2-3	\N
270	202607	Sd57w	Oka	4-3	\N
266	202607	Sd56e	Amao	4-3	\N
261	202607	Sd53w	Chiyoyamato	4-3	\N
330	202607	Sd51w	Fujinowaka	3-4	\N
256	202607	Sd50e	Daigoyama	4-3	\N
322	202607	Sd47w	Hakuda	3-4	\N
233	202607	Sd46e	Hamanoumi	5-2	\N
226	202607	Sd44e	Shoryu	5-2	\N
334	202607	Sd42e	Karino	2-5	\N
240	202607	Sd39w	Hoshuzan	4-3	\N
319	202607	Sd37w	Tomiyutaka	2-5	\N
314	202607	Sd35e	Chiyotaiyo	2-5	\N
295	202607	Sd33w	Tenei	3-4	\N
223	202607	Sd31e	Suyama	4-3	\N
103	202607	Sd29w	Tochimusashi	7-0	D
277	202607	Sd28e	Asakiryu	3-4	\N
189	202607	Sd24w	Kototsubasa	5-2	\N
214	202607	Sd22w	Hodaka	4-3	\N
212	202607	Sd21e	Izumifuji	4-3	\N
206	202607	Sd19e	Kazeeidai	4-3	\N
243	202607	Sd16w	Daishinkai	3-4	\N
174	202607	Sd15e	Okada	5-2	\N
137	202607	Sd12e	Ohata	6-1	\N
230	202607	Sd10w	Chiyotaiho	3-4	\N
227	202607	Sd8e	Dairinzan	3-4	\N
182	202607	Sd7e	Ieshima	4-3	\N
175	202607	Sd4e	Yumenofuji	4-3	\N
85	202607	Sd3e	Tenshoyama	7-0	Y
232	202607	Sd1e	Goosho	2-5	\N
165	202607	Ms58e	Kaida	4-3	\N
161	202607	Ms56e	Tenrosei	4-3	\N
216	202607	Ms53w	Kiryuko	2-2-3	\N
153	202607	Ms50w	Higonomaru	4-3	\N
150	202607	Ms49e	Toseiryu	4-3	\N
142	202607	Ms46w	Satorufuji	4-3	\N
131	202607	Ms45e	Kakueizan	5-2	\N
138	202607	Ms42w	Dewataikai	4-3	\N
170	202607	Ms40e	Ryuji	3-4	\N
169	202607	Ms39e	Takahara	3-4	\N
95	202607	Ms36w	Wakamiyabi	6-1	D
158	202607	Ms35e	Shiroma	3-4	\N
108	202607	Ms32w	Shimanoumi	5-2	\N
121	202607	Ms31e	Kazenoumi	4-3	\N
118	202607	Ms29w	Obara	4-3	\N
181	202607	Ms27e	Ikazuchido	1-6	\N
106	202607	Ms24w	Tokunomusashi	4-3	\N
132	202607	Ms23e	Gyokuozan	3-4	\N
98	202607	Ms21e	Osanai	5-2	\N
99	202607	Ms19e	Kitadaichi	4-3	\N
77	202607	Ms17e	Ryuho	6-1	D
155	202607	Ms15e	Asonoyama	1-6	\N
88	202607	Ms12w	Kamito	4-3	\N
72	202607	Ms11e	Asahifuji	6-1	Y
80	202607	Ms8e	Okaryu	4-3	\N
74	202607	Ms6e	Himukamaru	5-2	\N
76	202607	Ms5e	Tochikodai	4-3	\N
84	202607	Ms2e	Gojinyu	3-5	\N
60	202607	J12e	Tohakuryu	8-7	\N
63	202607	J11e	Kagayaki	7-8	\N
49	202607	J6w	Kazekeno	8-7	\N
43	202607	J3w	Dewanoryu	9-6	\N
57	202607	J3e	Ryuden	4-11	\N
44	202607	J1w	Kyokukaiyu	7-8	\N
46	202607	M15w	Kazuma	5-10	\N
29	202607	M14e	Kinbozan	9-6	\N
23	202607	M13e	Nishikifuji	10-5	\N
36	202607	M9w	Tobizaru	5-10	\N
30	202607	M8e	Wakamotoharu	6-9	\N
11	202607	M7e	Kotoeiho	11-4	K
9	202607	M4e	Daieisho	10-5	\N
7	202607	M1e	Fujinokawa	8-7	S
587	202607	Mz	Kuwae	2-1	\N
584	202607	Mz	Joshoyu	2-0	\N
585	202607	Mz	Eisei	2-0	\N
588	202607	Mz	Inoue	2-1	\N
589	202607	Mz	Tengakufuji	2-2	\N
512	202607	Jk17w	Kyokuhayate	4-3	\N
567	202607	Jk12e	Kazenohana	3-4	\N
565	202607	Jk10w	Chiyoshinzan	3-4	\N
564	202607	Jk8w	Kotokawabuchi	3-4	\N
571	202607	Jk6e	Okuniyama	2-5	\N
485	202607	Jk4e	Minami	4-3	\N
483	202607	Jk2e	Wakaarata	4-3	\N
549	202607	Jd99e	Wakahasegawa	3-4	\N
447	202607	Jd82w	Musashiumi	4-3	\N
425	202607	Jd80w	Ai	5-2	\N
444	202607	Jd79e	Tochihayate	4-3	\N
539	202607	Jd77e	Tokio	2-5	\N
527	202607	Jd72w	Shinseido	3-4	\N
408	202607	Jd70e	Tochikasuga	5-2	\N
515	202607	Jd62w	Futagawa	3-4	\N
506	202607	Jd59e	Fujinonami	3-4	\N
388	202607	Jd54e	Masarufuji	5-2	\N
370	202607	Jd46w	Ishiazuma	5-2	\N
490	202607	Jd40e	Kyokugosei	3-4	\N
354	202607	Jd38w	Tenryuyama	5-2	\N
378	202607	Jd35w	Tsurugifuji	4-3	\N
286	202607	Jd33e	Kawazoe	6-1	\N
374	202607	Jd31w	Asaazuma	4-3	\N
367	202607	Jd29w	Goseimaru	4-3	\N
335	202607	Jd26w	Seido	5-2	\N
475	202607	Jd23w	Kyokushori	2-5	\N
353	202607	Jd22w	Matsugi	4-3	\N
435	202607	Jd12e	Sadanokuni	3-4	\N
302	202607	Jd10w	Fujimusashi	5-2	\N
451	202607	Jd6w	Ryubumaru	2-5	\N
440	202607	Sd77e	Shoketsu	1-6	\N
398	202607	Sd75w	Chiyotaisei	3-4	\N
410	202607	Sd73e	Hitachigo	2-5	\N
274	202607	Sd71e	Kyokutairyu	5-2	\N
368	202607	Sd69w	Fujiyuho	3-4	\N
356	202607	Sd66e	Suio	3-4	\N
279	202607	Sd63w	Churafuji	4-3	\N
250	202607	Sd60e	Musubiyama	5-2	\N
343	202607	Sd55w	Kaiyuma	3-4	\N
391	202607	Sd53e	Shuji	1-3-3	\N
237	202607	Sd49e	Shoji	5-2	\N
225	202607	Sd43e	Kisenoumi	5-2	\N
303	202607	Sd36w	Otsuna	3-4	\N
208	202607	Sd34w	Rakanji	5-2	\N
282	202607	Sd29e	Asazenshin	3-4	\N
229	202607	Sd8w	Kyoda	3-4	\N
184	202607	Sd7w	Tochinobori	4-3	\N
220	202607	Sd4w	Chiyoraizan	3-4	\N
156	202607	Sd2w	Asagyokusei	5-2	\N
606	202607	Ms57w	Daishomaru	3-4	\N
205	202607	Ms57e	Hinataryu	3-4	\N
234	202607	Ms53e	Yago	1-6	\N
196	202607	Ms52e	Okinohama	3-4	\N
151	202607	Ms50e	Tsurubayashi	4-3	\N
143	202607	Ms47e	Haruyama	4-3	\N
197	202607	Ms45w	Gonosho	2-5	\N
178	202607	Ms43e	Kiyonoumi	3-4	\N
125	202607	Ms42e	Goseizan	5-2	\N
160	202607	Ms37e	Honoikazuchi	3-4	\N
173	202607	Ms34w	Ienoshima	2-5	\N
120	202607	Ms30w	Inami	4-3	\N
144	202607	Ms28e	Hogasho	3-4	\N
104	202607	Ms25w	Gyotoku	5-2	\N
101	202607	Ms22w	Anhibiki	5-2	\N
152	202607	Ms22e	Asanoryu	2-5	\N
140	202607	Ms20e	Tochimaru	2-5	\N
126	202607	Ms16w	Kurohimeyama	2-5	\N
89	202607	Ms13e	Hokutenkai	4-3	\N
82	202607	Ms4e	Mudoho	3-4	\N
68	202607	Ms2w	Tokifudo	4-3	\N
70	202607	J14w	Nishikigi	7-8	\N
59	202607	J11w	Enho	8-7	\N
58	202607	J8w	Hatsuyama	7-8	\N
37	202607	M10w	Chiyoshoma	5-10	\N
18	202607	M8w	Roga	9-6	\N
31	202607	M6e	Shodai	5-10	\N
15	202607	M2w	Churanoumi	7-8	\N
1	202607	Y1w	Onosato	9-6	\N
586	202607	Mz	Hokuto	2-1	\N
590	202607	Mz	Yamaguchi	1-3	\N
570	202607	Jk18w	Chiyonotaka	3-4	\N
568	202607	Jk14w	Wakasasaki	3-4	\N
472	202607	Jd96e	Sanukiryu	4-3	\N
468	202607	Jd94w	Fujinoteru	4-3	\N
544	202607	Jd93e	Kumanishiki	3-4	\N
441	202607	Jd91e	Suigafuji	5-2	\N
458	202607	Jd88e	Yamanobe	4-3	\N
536	202607	Jd86e	Kotoyoshino	3-4	\N
530	202607	Jd74w	Sumiyoshi	3-4	\N
427	202607	Jd68w	Umeyama	4-3	\N
522	202607	Jd66w	Tosoumi	3-4	\N
529	202607	Jd64w	Hirose	2-5	\N
418	202607	Jd59w	Kukio	4-3	\N
413	202607	Jd56e	Hienriki	4-3	\N
510	202607	Jd51e	Mitsurufuji	2-5	\N
497	202607	Jd49e	Asasakurai	3-4	\N
496	202607	Jd47e	Tsuyasato	3-4	\N
396	202607	Jd44w	Sekizuka	4-3	\N
390	202607	Jd42w	Chiyonoteru	4-3	\N
336	202607	Jd27e	Masakifuji	5-2	\N
456	202607	Jd19e	Mikinosato	3-4	\N
480	202607	Jd17e	Terutaka	1-6	\N
340	202607	Jd15e	Tsukubayama	4-3	\N
300	202607	Jd9e	Kaihiryu	5-2	\N
320	202607	Jd5e	Dairaido	4-3	\N
415	202607	Jd2e	Oginosho	3-4	\N
407	202607	Sd80w	Daishoki	3-4	\N
312	202607	Sd80e	Shoran	4-3	\N
412	202607	Sd67w	Tochimitsuru	1-6	\N
379	202607	Sd61w	Daikinryu	2-5	\N
344	202607	Sd58e	Asashinjo	3-4	\N
257	202607	Sd50w	Harunishiki	4-3	\N
317	202607	Sd46w	Yutakasho	3-4	\N
247	202607	Sd45w	Yoshiyasu	4-3	\N
305	202607	Sd41w	Hokutosakae	3-4	\N
238	202607	Sd38e	Bushozan	4-3	\N
291	202607	Sd32e	Fujiso	3-4	\N
202	202607	Sd30e	Kyokutendo	5-2	\N
315	202607	Sd26w	Inaba	1-6	\N
218	202607	Sd25w	Tenshoma	4-3	\N
209	202607	Sd20w	Agora	4-3	\N
180	202607	Sd18w	Oyamatoumi	5-2	\N
244	202607	Sd17w	Tokikenryu	3-4	\N
201	202607	Sd14w	Gonowaka	4-3	\N
263	202607	Sd13w	Nishikikuni	2-5	\N
166	202607	Sd11w	Hamayutaka	5-2	\N
167	202607	Ms38w	Kirinryu	3-4	\N
114	202607	Ms34e	Mineyaiba	5-2	\N
147	202607	Ms29e	Oyamada	3-4	\N
94	202607	Ms14w	Kyokumizuno	4-3	\N
116	202607	Ms10w	Kaiseijo	2-5	\N
97	202607	Ms7w	Akua	3-4	\N
96	202607	Ms6w	Sazanami	3-4	\N
71	202607	J9w	Nishinoryu	4-11	\N
51	202607	J2w	Sadanoumi	5-10	\N
26	202607	M5e	Ura	5-10	\N
28	202607	K1w	Oho	2-13	\N
14	202607	M2e	Gonoyama	7-8	\N
591	202607	Mz	Daiko	1-3	\N
558	202607	Jk7e	Kotohiranuma	3-4	\N
555	202607	Jk1e	Shishimaru	3-4	\N
552	202607	Jd90w	Sadanojo	2-3-2	\N
535	202607	Jd84e	Tenichi	3-4	\N
534	202607	Jd83e	Seiseigo	3-4	\N
540	202607	Jd78e	Urutora	2-5	\N
533	202607	Jd71w	Wakaikki	2-5	\N
511	202607	Jd61w	Yoshiazuma	3-4	\N
508	202607	Jd60w	Asatenmai	3-4	\N
382	202607	Jd53w	Akinishiki	5-2	\N
504	202607	Jd45w	Miyatani	2-5	\N
384	202607	Jd39w	Asahanshin	4-3	\N
478	202607	Jd34e	Matsuzawa	3-4	\N
360	202607	Jd25w	Amidaishin	4-3	\N
461	202607	Jd24e	Ibuki	3-4	\N
462	202607	Jd14e	Tanaka	2-5	\N
416	202607	Jd3e	Kaihakusho	3-4	\N
290	202607	Sd69e	Takanoryu	4-3	\N
357	202607	Sd66w	Ayanofuji	3-4	\N
338	202607	Sd52e	Goseiryu	3-4	\N
301	202607	Sd25e	Minorufuji	2-5	\N
262	202607	Sd23e	Yurikisho	3-4	\N
203	202607	Sd15w	Kiyonohana	4-3	\N
267	202607	Sd6w	Taniguchi	1-6	\N
217	202607	Ms55w	Soma	2-5	\N
188	202607	Ms47w	Denuma	3-4	\N
172	202607	Ms33e	Shimizuumi	2-5	\N
111	202607	Ms26w	Tochiseiryu	4-3	\N
93	202607	Ms14e	Nobehara	4-3	\N
81	202607	Ms3e	Fujitensei	3-4	\N
16	202607	M1w	Takanosho	6-9	\N
25	202607	M3e	Hiradoumi	4-11	\N
569	202607	Jk17e	Uza	3-4	\N
574	202607	Jk13w	Kyonosato	2-5	\N
562	202607	Jk7w	Kokubo	3-4	\N
467	202607	Jd93w	Tamanotora	4-3	\N
430	202607	Jd70w	Fubu	4-3	\N
513	202607	Jd52e	Motoazuma	2-5	\N
502	202607	Jd43e	Yukiamami	2-5	\N
474	202607	Jd32w	Satomatsunaga	3-4	\N
457	202607	Jd20e	Daitengu	3-4	\N
455	202607	Jd8e	Hokutoyoshi	2-5	\N
318	202607	Jd4e	Kototaiho	4-3	\N
404	202607	Sd79e	Furanshisu	3-4	\N
397	202607	Sd74w	Asanojo	3-4	\N
347	202607	Sd63e	Dogo	3-4	\N
269	202607	Sd56w	Ikazuchihayate	4-3	\N
328	202607	Sd49w	Kumanoryu	3-4	\N
308	202607	Sd44w	Fukutsuumi	3-4	\N
323	202607	Sd40w	Hakuomaru	2-5	\N
304	202607	Sd40e	Uchima	3-4	\N
235	202607	Sd35w	Akitoba	4-3	\N
278	202607	Sd28w	Ebisumaru	3-4	\N
241	202607	Sd5w	Furuta	2-5	\N
219	202607	Sd3w	Wakaikazuchi	3-4	\N
200	202607	Ms54w	Kassho	3-4	\N
179	202607	Ms43w	Kiyota	3-4	\N
135	202607	Ms40w	Hananofuji	4-3	\N
186	202607	Ms38e	Nionoumi	2-5	\N
133	202607	Ms23w	Tatsubayama	3-4	\N
122	202607	Ms20w	Uzumasa	3-4	\N
115	202607	Ms16e	Ryusho	3-4	\N
83	202607	Ms5w	Kotokuzan	3-4	\N
48	202607	M15e	Onokatsu	4-11	\N
493	202607	Jd28w	Watatani	1-6	\N
459	202607	Jd21w	Mimurodake	3-4	\N
431	202607	Jd1e	Daitenshin	2-5	\N
348	202607	Sd54e	Kyokutaiga	2-5	\N
345	202607	Sd48e	Ryuma	2-5	\N
275	202607	Sd17e	Chiyonokatsu	2-5	\N
149	202607	Ms48w	Yabugasaki	4-3	\N
109	202607	Ms8w	Takakento	2-5	\N
112	202607	Ms1w	Daikosho	1-4-2	\N
65	202607	J10w	Tamashoho	6-9	\N
67	202607	J7w	Meisei	4-11	\N
577	202607	Jk13e	Moriurara	1-6	\N
576	202607	Jk4w	Itakozakura	1-6	\N
553	202607	Jd91w	Okuni	2-5	\N
548	202607	Jd89e	Kazeoki	2-5	\N
551	202607	Jd80e	Setonoryu	1-6	\N
538	202607	Jd67w	Gokishin	1-6	\N
520	202607	Jd57w	Ikazuchiarata	2-5	\N
501	202607	Jd50e	Hokuyozan	3-4	\N
521	202607	Jd48w	Hishuyama	1-6	\N
486	202607	Jd36w	Kyokurenma	3-4	\N
476	202607	Jd16w	Wakahomura	1-6	\N
411	202607	Sd74e	Tsurunosato	2-5	\N
399	202607	Sd65e	Hikarumusashi	2-5	\N
272	202607	Sd58w	Oshozan	4-3	\N
293	202607	Sd33e	Wakenokaze	3-4	\N
271	202607	Sd23w	Kuranofuji	3-4	\N
255	202607	Sd10e	Shunrai	2-5	\N
221	202607	Ms60w	Toshoyama	2-5	\N
187	202607	Ms39w	Sadanohikari	2-5	\N
171	202607	Ms32e	Higonoumi	2-5	\N
145	202607	Ms28w	Oshoryu	3-4	\N
119	202607	Ms18w	Hanahibiki	3-4	\N
50	202607	M11w	Mitakeumi	2-13	\N
573	202607	Jk10e	Shimano	2-5	\N
559	202607	Jd97e	Kyokutaiyo	2-4-1	\N
547	202607	Jd76e	Yamada	1-6	\N
528	202607	Jd64e	Asakawasumi	2-5	\N
519	202607	Jd55e	Biganzan	2-5	\N
488	202607	Jd37w	Takasu	3-4	\N
469	202607	Jd18e	Shotaimu	2-5	\N
424	202607	Sd78e	Sakabayashi	2-5	\N
373	202607	Sd60w	Ryuseiyama	2-5	\N
339	202607	Sd43w	Kikunoshiro	2-5	\N
325	202607	Sd31w	Kototaiga	1-6	\N
283	202607	Sd19w	Gohakuun	2-5	\N
210	202607	Ms59e	Kotodaishin	3-4	\N
159	202607	Ms35w	Tokitenran	3-4	\N
110	202607	Ms9e	Gonoumi	2-5	\N
579	202607	Jk20e	Honda	1-6	\N
499	202607	Jd30e	Hagane	1-6	\N
452	202607	Jd7e	Takataisho	2-5	\N
392	202607	Sd55e	Kayatoiwa	1-6	\N
231	202607	Ms51e	Daihisho	1-6	\N
157	202607	Ms17w	Tendozan	1-6	\N
541	202607	Jd81w	Kotodaigo	2-0-5	\N
578	202607	Jk15e	Somanoshin	1-0-6	\N
542	202607	Jd73w	Hara	1-6	\N
471	202607	Jd11w	Maniwayama	1-6	\N
284	202607	Sd13e	Kazeyuki	1-6	\N
588	202609	Jk19w	Inoue	6-1	\N
584	202609	Jk17w	Joshoyu	7-0	\N
577	202609	Jk14e	Moriurara	1-6	\N
575	202609	Jk13e	Higonoryu	2-5	\N
574	202609	Jk12w	Kyonosato	2-5	\N
570	202609	Jk10w	Chiyonotaka	5-2	\N
564	202609	Jk7w	Kotokawabuchi	4-3	\N
559	202609	Jk5e	Kyokutaiyo	4-3	\N
553	202609	Jk2e	Okuni	4-3	\N
550	202609	Jd100w	Tsurunofuji	5-2	\N
546	202609	Jd98w	Kototerao	3-4	\N
543	202609	Jd97e	Daishisho	5-2	\N
539	202609	Jd95e	Tokio	4-3	\N
533	202609	Jd92e	Wakaikki	3-4	\N
529	202609	Jd90e	Hirose	2-5	\N
527	202609	Jd89e	Shinseido	6-1	\N
522	202609	Jd86w	Tosoumi	4-3	\N
516	202609	Jd83w	Dewanowaka	5-2	\N
511	202609	Jd81e	Yoshiazuma	4-3	\N
508	202609	Jd79w	Asatenmai	3-4	\N
502	202609	Jd76w	Yukiamami	4-3	\N
499	202609	Jd75e	Hagane	2-5	\N
496	202609	Jd73w	Tsuyasato	3-4	\N
491	202609	Jd71e	Yamane	6-1	\N
487	202609	Jd69e	Kato	3-4	\N
484	202609	Jd67w	Kikuchi	4-3	\N
480	202609	Jd65w	Terutaka	3-4	\N
475	202609	Jd63e	Kyokushori	5-2	\N
471	202609	Jd61e	Maniwayama	3-4	\N
467	202609	Jd59e	Tamanotora	2-5	\N
464	202609	Jd57w	Shimabukuro	3-4	\N
459	202609	Jd55e	Banju	2-5	\N
453	202609	Jd52e	Onbashira	5-2	\N
452	202609	Jd51w	Takataisho	5-2	\N
446	202609	Jd48w	Fukuazuma	4-3	\N
441	202609	Jd46e	Suigafuji	6-1	\N
435	202609	Jd43e	Sadanokuni	3-4	\N
433	202609	Jd42e	Datenomori	2-5	\N
429	202609	Jd40e	Tsurunoumi	4-3	\N
426	202609	Jd38w	Hokutoshin	1-6	\N
422	202609	Jd36w	Soseizan	5-2	\N
418	202609	Jd34w	Kukio	3-4	\N
413	202609	Jd32e	Hienriki	4-3	\N
409	202609	Jd30e	Kiboho	6-1	\N
406	202609	Jd28w	Kazeoka	3-4	\N
402	202609	Jd26w	Reonmaru	3-4	\N
394	202609	Jd22w	Kikushoki	3-4	\N
390	202609	Jd20w	Chiyonoteru	3-4	\N
387	202609	Jd19e	Amane	7-0	\N
382	202609	Jd16w	Akinishiki	3-4	\N
377	202609	Jd14e	Taranami	5-2	\N
373	202609	Jd12e	Ryuseiyama	3-4	\N
370	202609	Jd10w	Ishiazuma	4-3	\N
362	202609	Jd6w	Ryutsukasa	4-3	\N
360	202609	Jd5w	Amidaishin	3-4	\N
355	202609	Jd3e	Hakuryu	2-3-2	\N
352	202609	Jd1w	Anryukai	4-3	\N
348	202609	Sd79w	Kyokutaiga	4-3	\N
344	202609	Sd77w	Asashinjo	6-1	\N
337	202609	Sd74e	Nojima	4-3	\N
336	202609	Sd73w	Masakifuji	2-5	\N
332	202609	Sd71w	Koki	4-3	\N
327	202609	Sd69e	Ikazuchiarashi	6-1	\N
323	202609	Sd67e	Hakuomaru	4-3	\N
319	202609	Sd65e	Tomiyutaka	4-3	\N
316	202609	Sd63w	Hatooka	2-5	\N
312	202609	Sd61w	Shoran	4-3	\N
308	202609	Sd59w	Fukutsuumi	2-5	\N
304	202609	Sd57w	Uchima	3-4	\N
300	202609	Sd55w	Kaihiryu	3-4	\N
295	202609	Sd53e	Tenei	6-1	\N
292	202609	Sd51w	Naya	6-1	\N
288	202609	Sd49w	Kitanosho	4-3	\N
284	202609	Sd47w	Kazeyuki	3-4	\N
279	202609	Sd45e	Churafuji	4-3	\N
275	202609	Sd43e	Chiyonokatsu	4-3	\N
271	202609	Sd41e	Kuranofuji	3-4	\N
266	202609	Sd38w	Amao	5-2	\N
263	202609	Sd37e	Nishikikuni	3-4	\N
258	202609	Sd34w	Suzunofuji	5-2	\N
253	202609	Sd32e	Sekishoryu	4-3	\N
249	202609	Sd30e	Kaishinmaru	3-4	\N
247	202609	Sd29e	Yoshiyasu	6-1	\N
240	202609	Sd25w	Hoshuzan	3-4	\N
236	202609	Sd23w	Hakuonada	5-2	\N
233	202609	Sd22e	Hamanoumi	5-2	\N
228	202609	Sd19w	Seiyu	5-2	\N
224	202609	Sd17w	Aron	3-4	\N
220	202609	Sd15w	Chiyoraizan	2-5	\N
216	202609	Sd13w	Kiryuko	4-3	\N
212	202609	Sd11w	Izumifuji	4-3	\N
207	202609	Sd9e	Kawamura	4-3	\N
202	202609	Sd6w	Kyokutendo	3-4	\N
199	202609	Sd5e	Asakoki	4-3	\N
194	202609	Sd2w	Shosei	6-1	\N
191	202609	Sd1e	Kanpuzan	5-2	\N
189	202609	Ms60e	Kototsubasa	4-3	\N
182	202609	Ms56w	Ieshima	4-3	\N
178	202609	Ms54w	Kiyonoumi	2-5	\N
175	202609	Ms53e	Yumenofuji	6-1	\N
170	202609	Ms50w	Ryuji	5-2	\N
165	202609	Ms48e	Kaida	2-5	\N
161	202609	Ms46e	Tenrosei	4-3	\N
157	202609	Ms44e	Tendozan	3-4	\N
152	202609	Ms41w	Asanoryu	5-2	\N
148	202609	Ms39w	Nishiomoto	4-3	\N
145	202609	Ms38e	Oshoryu	4-3	\N
140	202609	Ms35w	Tochimaru	5-2	\N
136	202609	Ms33w	Shimazuumi	4-3	\N
133	202609	Ms32e	Tatsubayama	4-3	\N
129	202609	Ms30e	Mienofuji	3-4	\N
124	202609	Ms27w	Kaigo	3-4	\N
118	202609	Ms24w	Obara	4-3	\N
115	202609	Ms23e	Ryusho	6-1	\N
112	202609	Ms21w	Daikosho	4-3	\N
107	202609	Ms19e	Koseiryu	4-3	\N
102	202609	Ms16w	Otsuji	5-2	\N
98	202609	Ms14w	Osanai	4-3	\N
95	202609	Ms13e	Wakamiyabi	4-3	\N
89	202609	Ms10e	Hokutenkai	3-4	\N
85	202609	Ms8e	Tenshoyama	6-1	\N
82	202609	Ms6w	Mudoho	4-3	\N
75	202609	Ms3e	Daikisho	3-4	\N
72	202609	Ms1w	Asahifuji	6-1	\N
71	202609	Ms1e	Nishinoryu	3-4	\N
68	202609	J13w	Tokifudo	7-8	\N
66	202609	J12w	Kayo	11-4	\N
64	202609	J11w	Hitoshi	9-6	\N
63	202609	J11e	Kagayaki	11-4	\N
61	202609	J10e	Nabatame	9-6	\N
59	202609	J9e	Enho	7-8	\N
57	202609	J8e	Ryuden	9-6	\N
54	202609	J6w	Shirokuma	6-9	\N
53	202609	J6e	Kitanowaka	11-4	\N
51	202609	J5e	Sadanoumi	3-12	\N
49	202609	J4e	Kazekeno	8-7	\N
46	202609	J2w	Kazuma	6-9	\N
45	202609	J2e	Daiseizan	8-7	\N
43	202609	J1e	Dewanoryu	10-5	\N
39	202609	M15w	Tokihayate	8-7	\N
38	202609	M15e	Asasuiryu	8-7	\N
34	202609	M13e	Asakoryu	9-6	\N
33	202609	M12w	Asahakuryu	8-7	\N
30	202609	M11e	Wakamotoharu	10-5	\N
29	202609	M10w	Kinbozan	9-6	\N
26	202609	M9e	Ura	10-5	\N
24	202609	M8e	Takerufuji	9-6	\N
22	202609	M7e	Fujiseiun	9-6	\N
20	202609	M6e	Asanoyama	10-5	\N
19	202609	M5w	Oshoma	6-9	\N
16	202609	M4e	Takanosho	4-9-2	\N
15	202609	M3w	Churanoumi	10-5	\N
7	202609	S1w	Fujinokawa	11-4	\N
6	202609	S1e	Atamifuji	8-7	\N
5	202609	O2e	Aonishiki	11-4	\N
4	202609	O1w	Kotozakura	9-6	\N
3	202609	O1e	Kirishima	8-7	\N
1	202609	Y1e	Onosato	12-3	\N
590	202609	Jk20w	Chiyoshinkai	4-3	\N
586	202609	Jk18w	Hokuto	6-1	\N
582	202609	Jk16w	Fukufukumaru	4-3	\N
571	202609	Jk11e	Okuniyama	3-4	\N
567	202609	Jk9e	Kazenohana	2-5	\N
566	202609	Jk8w	Akenoyama	2-5	\N
560	202609	Jk5w	Kotofuno	5-2	\N
557	202609	Jk4e	Azumayama	4-3	\N
555	202609	Jk3e	Shishimaru	4-3	\N
549	202609	Jd100e	Wakahasegawa	5-2	\N
544	202609	Jd97w	Kumanishiki	3-1-3	\N
537	202609	Jd94e	Chiyokozan	5-2	\N
535	202609	Jd93e	Tenichi	3-4	\N
531	202609	Jd91e	Kaigyokusei	3-4	\N
526	202609	Jd88w	Chiyofuku	4-3	\N
523	202609	Jd87e	Kokuryunami	1-2-4	\N
519	202609	Jd85e	Biganzan	6-1	\N
513	202609	Jd82e	Motoazuma	3-4	\N
509	202609	Jd80e	Kakuho	6-1	\N
506	202609	Jd78w	Fujinonami	4-3	\N
503	202609	Jd77e	Hidano	5-2	\N
498	202609	Jd74w	Matsugashima	5-2	\N
494	202609	Jd72w	Azuma	5-2	\N
489	202609	Jd70e	Ideno	4-3	\N
486	202609	Jd68w	Kyokurenma	3-4	\N
481	202609	Jd66e	Ibata	4-3	\N
477	202609	Jd64e	Ogawa	6-1	\N
474	202609	Jd62w	Satomatsunaga	3-4	\N
469	202609	Jd60e	Shotaimu	4-3	\N
466	202609	Jd58w	Kosei	5-2	\N
461	202609	Jd56e	Ibuki	5-2	\N
456	202609	Jd53w	Mikinosato	3-4	\N
449	202609	Jd50e	Fukushoryu	3-4	\N
447	202609	Jd49e	Musashiumi	4-3	\N
443	202609	Jd47e	Soga	5-2	\N
440	202609	Jd45w	Shoketsu	4-3	\N
438	202609	Jd44w	Kaiso	3-4	\N
432	202609	Jd41w	Kenshin	6-1	\N
428	202609	Jd39w	Hanenoyama	5-2	\N
423	202609	Jd37e	Tochiaoi	6-1	\N
420	202609	Jd35w	Wakazakura	5-2	\N
416	202609	Jd33w	Kaihakusho	2-5	\N
412	202609	Jd31w	Tochimitsuru	5-2	\N
407	202609	Jd29e	Daishoki	3-4	\N
403	202609	Jd27e	Soedayama	4-3	\N
399	202609	Jd25e	Hikarumusashi	5-2	\N
397	202609	Jd24e	Asanojo	2-5	\N
392	202609	Jd21w	Kayatoiwa	4-3	\N
389	202609	Jd20e	Asarikimaru	3-4	\N
383	202609	Jd17e	Ikazuchishu	4-3	\N
380	202609	Jd15w	Tosashimizu	5-2	\N
376	202609	Jd13w	Katsunofuji	4-3	\N
372	202609	Jd11w	Najima	5-2	\N
368	202609	Jd9w	Fujiyuho	4-3	\N
361	202609	Jd6e	Kakizoe	6-1	\N
357	202609	Jd4e	Ayanofuji	5-2	\N
354	202609	Jd2w	Tenryuyama	4-3	\N
349	202609	Sd80e	Daigozakura	3-4	\N
346	202609	Sd78w	Hokutoshu	4-3	\N
342	202609	Sd76w	Ryusei	5-2	\N
340	202609	Sd75w	Tsukubayama	3-4	\N
334	202609	Sd72w	Karino	3-4	\N
330	202609	Sd70w	Fujinowaka	5-2	\N
325	202609	Sd68e	Kototaiga	3-4	\N
322	202609	Sd66w	Hakuda	4-3	\N
317	202609	Sd64e	Yutakasho	5-0-2	\N
314	202609	Sd62w	Chiyotaiyo	5-2	\N
310	202609	Sd60w	Takaarashi	4-2-1	\N
305	202609	Sd58e	Hokutosakae	5-2	\N
301	202609	Sd56e	Minorufuji	4-3	\N
298	202609	Sd54w	Tokinohira	5-2	\N
293	202609	Sd52e	Wakenokaze	4-3	\N
289	202609	Sd50e	Sunasaka	1-6	\N
286	202609	Sd48w	Kawazoe	5-2	\N
282	202609	Sd46w	Asazenshin	3-4	\N
277	202609	Sd44e	Asakiryu	2-5	\N
274	202609	Sd42w	Kyokutairyu	5-2	\N
270	202609	Sd40w	Oka	5-2	\N
264	202609	Sd37w	Kobayashi	7-0	\N
260	202609	Sd35w	Chiyonoo	4-3	\N
256	202609	Sd33w	Daigoyama	4-3	\N
252	202609	Sd31w	Awanoumi	3-4	\N
246	202609	Sd28w	Shironoryu	2-5	\N
244	202609	Sd27w	Tokikenryu	3-4	\N
239	202609	Sd25e	Tosamidori	4-3	\N
235	202609	Sd23e	Akitoba	4-3	\N
230	202609	Sd20w	Chiyotaiho	3-4	\N
226	202609	Sd18w	Shoryu	6-1	\N
222	202609	Sd16w	Akiyoshi	5-2	\N
217	202609	Sd14e	Soma	4-3	\N
213	202609	Sd12e	Yamato	5-2	\N
210	202609	Sd10w	Kotodaishin	3-4	\N
205	202609	Sd8e	Hinataryu	5-2	\N
200	202609	Sd5w	Kassho	3-4	\N
197	202609	Sd4e	Gonosho	4-3	\N
192	202609	Sd1w	Seigo	5-2	\N
187	202609	Ms59e	Sadanohikari	2-5	\N
185	202609	Ms58e	Rinko	3-4	\N
181	202609	Ms56e	Ikazuchido	6-1	\N
176	202609	Ms53w	Kazemitsuki	3-4	\N
173	202609	Ms52e	Ienoshima	5-2	\N
169	202609	Ms50e	Takahara	5-2	\N
162	202609	Ms46w	Kitaharima	4-3	\N
159	202609	Ms45e	Tokitenran	3-4	\N
154	202609	Ms42w	Aratakayama	5-2	\N
150	202609	Ms40w	Toseiryu	4-3	\N
146	202609	Ms38w	Yonezawaryu	5-2	\N
143	202609	Ms37e	Haruyama	6-1	\N
139	202609	Ms35e	Daimasakari	3-4	\N
134	202609	Ms32w	Mikazuchiyama	5-2	\N
130	202609	Ms30w	Kaishin	3-4	\N
127	202609	Ms29e	Awanokuni	3-4	\N
122	202609	Ms26w	Uzumasa	2-5	\N
120	202609	Ms25w	Inami	7-0	\N
113	202609	Ms22e	Nihonyanagi	4-3	\N
108	202609	Ms19w	Shimanoumi	3-4	\N
105	202609	Ms18e	Omori	5-2	\N
101	202609	Ms16e	Anhibiki	3-4	\N
96	202609	Ms13w	Sazanami	4-3	\N
92	202609	Ms11w	Toshunryu	3-4	\N
87	202609	Ms9e	Fudoho	5-2	\N
84	202609	Ms7w	Gojinyu	5-2	\N
80	202609	Ms5w	Okaryu	3-4	\N
78	202609	Ms4w	Ikarigata	4-3	\N
69	202609	J14e	Tochitaikai	5-10	\N
67	202609	J13e	Meisei	7-8	\N
62	202609	J10w	Tanji	9-6	\N
60	202609	J9w	Tohakuryu	8-7	\N
55	202609	J7e	Midorifuji	7-8	\N
52	202609	J5w	Arashifuji	10-5	\N
48	202609	J3w	Onokatsu	8-7	\N
41	202609	M16w	Toshinofuji	9-6	\N
28	202609	M10e	Oho	7-8	\N
25	202609	M8w	Hiradoumi	9-6	\N
18	202609	M5e	Roga	6-9	\N
14	202609	M3e	Gonoyama	6-9	\N
11	202609	M1w	Kotoeiho	5-10	\N
594	202609	Mz	Onojo	1-0	\N
597	202609	Mz	Toramusashi	2-1	\N
598	202609	Mz	Sunamusashi	2-1	\N
599	202609	Mz	Matsunosato	2-0	\N
573	202609	Jk12e	Shimano	4-3	\N
569	202609	Jk10e	Uza	5-2	\N
554	202609	Jk2w	Bakukoshin	3-4	\N
551	202609	Jk1e	Setonoryu	4-3	\N
512	202609	Jd81w	Kyokuhayate	4-3	\N
507	202609	Jd79e	Sonoshun	2-5	\N
497	202609	Jd74e	Asasakurai	4-3	\N
495	202609	Jd73e	Hokutoizumi	3-4	\N
488	202609	Jd69w	Takasu	5-2	\N
473	202609	Jd62e	Daitensho	4-3	\N
465	202609	Jd58e	Kirinohana	4-3	\N
455	202609	Jd53e	Hokutoyoshi	4-3	\N
442	202609	Jd46w	Genbumaru	4-3	\N
431	202609	Jd41e	Daitenshin	5-2	\N
430	202609	Jd40w	Fubu	3-4	\N
419	202609	Jd35e	Dewanosora	4-3	\N
415	202609	Jd33e	Oginosho	4-3	\N
411	202609	Jd31e	Tsurunosato	4-3	\N
410	202609	Jd30w	Hitachigo	5-2	\N
401	202609	Jd26e	Kakusho	4-3	\N
388	202609	Jd19w	Masarufuji	3-4	\N
384	202609	Jd17w	Asahanshin	4-3	\N
374	202609	Jd12w	Asaazuma	2-5	\N
371	202609	Jd11e	Asahabataki	6-1	\N
359	202609	Jd5e	Kanryu	4-3	\N
353	202609	Jd2e	Matsugi	5-2	\N
347	202609	Sd79e	Dogo	3-4	\N
345	202609	Sd78e	Ryuma	4-3	\N
339	202609	Sd75e	Kikunoshiro	4-3	\N
338	202609	Sd74w	Goseiryu	5-2	\N
331	202609	Sd71e	Hokutoryu	5-2	\N
318	202609	Sd64w	Kototaiho	4-3	\N
313	202609	Sd62e	Tsugaruumi	3-4	\N
307	202609	Sd59e	Tokiryu	3-4	\N
306	202609	Sd58w	Shinyashiki	4-3	\N
302	202609	Sd56w	Fujimusashi	2-5	\N
291	202609	Sd51e	Fujiso	3-4	\N
287	202609	Sd49e	Wakaterumoto	5-2	\N
281	202609	Sd46e	Kojikara	4-3	\N
262	202609	Sd36w	Yurikisho	3-4	\N
250	202609	Sd30w	Musubiyama	5-2	\N
245	202609	Sd28e	Akinoyama	1-6	\N
243	202609	Sd27e	Daishinkai	6-1	\N
237	202609	Sd24e	Shoji	2-5	\N
229	202609	Sd20e	Kyoda	3-4	\N
223	202609	Sd17e	Suyama	3-4	\N
219	202609	Sd15e	Wakaikazuchi	3-4	\N
215	202609	Sd13e	Miyanokaze	3-4	\N
211	202609	Sd11e	Oginohama	2-5	\N
206	202609	Sd8w	Kazeeidai	4-3	\N
203	202609	Sd7e	Kiyonohana	3-4	\N
196	202609	Sd3w	Okinohama	3-4	\N
193	202609	Sd2e	Marusho	4-3	\N
190	202609	Ms60w	Chiyotora	4-3	\N
184	202609	Ms57w	Tochinobori	2-5	\N
183	202609	Ms57e	Imamura	4-3	\N
179	202609	Ms55e	Kiyota	5-2	\N
174	202609	Ms52w	Okada	3-4	\N
171	202609	Ms51e	Higonoumi	3-4	\N
166	202609	Ms48w	Hamayutaka	3-4	\N
158	202609	Ms44w	Shiroma	4-3	\N
156	202609	Ms43w	Asagyokusei	3-4	\N
155	202609	Ms43e	Asonoyama	3-4	\N
147	202609	Ms39e	Oyamada	4-3	\N
142	202609	Ms36w	Satorufuji	1-3-3	\N
141	202609	Ms36e	Anosho	4-3	\N
135	202609	Ms33e	Hananofuji	4-3	\N
132	202609	Ms31w	Gyokuozan	4-3	\N
126	202609	Ms28w	Kurohimeyama	5-2	\N
125	202609	Ms28e	Goseizan	1-2-4	\N
119	202609	Ms25e	Hanahibiki	5-2	\N
109	202609	Ms20e	Takakento	2-5	\N
104	202609	Ms17w	Gyotoku	4-3	\N
103	202609	Ms17e	Tochimusashi	3-4	\N
100	202609	Ms15w	Mita	5-2	\N
93	202609	Ms12e	Nobehara	3-4	\N
81	202609	Ms6e	Fujitensei	4-3	\N
79	202609	Ms5e	Fujisodai	2-5	\N
77	202609	Ms4e	Ryuho	4-3	\N
70	202609	J14w	Nishikigi	6-9	\N
44	202609	J1w	Kyokukaiyu	8-7	\N
37	202609	M14w	Chiyoshoma	5-10	\N
35	202609	M13w	Abi	8-7	\N
27	202609	M9w	Shishi	7-8	\N
23	202609	M7w	Nishikifuji	7-8	\N
17	202609	M4w	Fujiryoga	8-7	\N
12	202609	M2e	Takayasu	7-8	\N
595	202609	Mz	Jokoki	2-1	\N
601	202609	Mz	Shinmichi	1-2	\N
596	202609	Mz	Takano	1-3	\N
593	202609	Jk22e	Tadokoro	3-4	\N
587	202609	Jk19e	Kuwae	5-2	\N
585	202609	Jk18e	Eisei	4-3	\N
568	202609	Jk9w	Wakasasaki	3-4	\N
563	202609	Jk7e	Usagifuji	3-4	\N
558	202609	Jk4w	Kotohiranuma	3-4	\N
545	202609	Jd98e	Ryugi	4-3	\N
540	202609	Jd95w	Urutora	2-5	\N
536	202609	Jd93w	Kotoyoshino	3-4	\N
532	202609	Jd91w	Yamauchi	3-4	\N
528	202609	Jd89w	Asakawasumi	3-4	\N
525	202609	Jd88e	Hokutonada	5-2	\N
521	202609	Jd86e	Hishuyama	3-4	\N
515	202609	Jd83e	Futagawa	3-4	\N
504	202609	Jd77w	Bishomaru	3-4	\N
490	202609	Jd70w	Kyokugosei	4-3	\N
483	202609	Jd67e	Wakaarata	1-6	\N
478	202609	Jd64w	Matsuzawa	5-2	\N
470	202609	Jd60w	Koga	3-4	\N
462	202609	Jd56w	Tanaka	4-3	\N
450	202609	Jd50w	Daisho	3-4	\N
451	202609	Jd51e	Ryubumaru	1-3-3	\N
444	202609	Jd47w	Tochihayate	2-5	\N
436	202609	Jd43w	Daibasho	2-5	\N
424	202609	Jd37w	Sakabayashi	4-3	\N
405	202609	Jd28e	Aoifuji	3-4	\N
396	202609	Jd23w	Sekizuka	4-3	\N
393	202609	Jd22e	Datenoumi	5-2	\N
379	202609	Jd15e	Daikinryu	1-6	\N
366	202609	Jd8w	Asasubaru	5-2	\N
356	202609	Jd3w	Suio	3-4	\N
329	202609	Sd70e	Amakaze	3-4	\N
326	202609	Sd68w	Satsumasho	2-5	\N
321	202609	Sd66e	Mihamaumi	3-4	\N
297	202609	Sd54e	Nakazawa	2-1-4	\N
283	202609	Sd47e	Gohakuun	4-3	\N
278	202609	Sd44w	Ebisumaru	3-4	\N
273	202609	Sd42e	Takashoki	5-2	\N
267	202609	Sd39e	Taniguchi	3-4	\N
259	202609	Sd35e	Teraosho	4-3	\N
257	202609	Sd34e	Harunishiki	4-3	\N
231	202609	Sd21e	Daihisho	2-5	\N
116	202609	Ms23w	Kaiseijo	1-6	\N
91	202609	Ms11e	Tsushimanada	5-2	\N
65	202609	J12e	Tamashoho	6-9	\N
56	202609	J7w	Tomokaze	5-10	\N
50	202609	J4w	Mitakeumi	5-10	\N
47	202609	J3e	Tamawashi	10-5	\N
36	202609	M14e	Tobizaru	4-11	\N
9	202609	K1w	Daieisho	5-10	\N
10	202609	M1e	Kotoshoho	5-7-3	\N
8	202609	K1e	Hakunofuji	5-10	\N
548	202609	Jd99w	Kazeoki	4-3	\N
547	202609	Jd99e	Yamada	2-5	\N
538	202609	Jd94w	Gokishin	2-5	\N
517	202609	Jd84e	Kido	4-3	\N
510	202609	Jd80w	Mitsurufuji	5-2	\N
492	202609	Jd71w	Tochigidake	4-3	\N
482	202609	Jd66w	Aratobi	1-6	\N
476	202609	Jd63w	Wakahomura	4-3	\N
448	202609	Jd49w	Daishoheki	2-5	\N
439	202609	Jd45e	Komanofuji	3-4	\N
427	202609	Jd39e	Umeyama	3-4	\N
421	202609	Jd36e	Wakahizen	3-4	\N
414	202609	Jd32w	Sawayaka	2-5	\N
404	202609	Jd27w	Furanshisu	3-4	\N
378	202609	Jd14w	Tsurugifuji	3-4	\N
369	202609	Jd10e	Iinoryu	2-5	\N
365	202609	Jd8e	Oatari	1-6	\N
351	202609	Jd1e	Akatora	2-5	\N
328	202609	Sd69w	Kumanoryu	3-4	\N
303	202609	Sd57e	Otsuna	4-3	\N
296	202609	Sd53w	Sekimoto	2-5	\N
290	202609	Sd50w	Takanoryu	4-3	\N
280	202609	Sd45w	Kiyonoyama	3-4	\N
269	202609	Sd40e	Ikazuchihayate	2-5	\N
255	202609	Sd33e	Shunrai	4-3	\N
238	202609	Sd24w	Bushozan	4-3	\N
188	202609	Ms59w	Denuma	3-4	\N
172	202609	Ms51w	Shimizuumi	3-4	\N
149	202609	Ms40e	Yabugasaki	1-6	\N
137	202609	Ms34e	Ohata	2-5	\N
128	202609	Ms29w	Kaisho	2-5	\N
123	202609	Ms27e	Kaki	3-3-1	\N
114	202609	Ms22w	Mineyaiba	2-5	\N
99	202609	Ms15e	Kitadaichi	3-4	\N
83	202609	Ms7e	Kotokuzan	2-5	\N
58	202609	J8w	Hatsuyama	4-11	\N
589	202609	Jk20e	Tengakufuji	5-2	\N
576	202609	Jk13w	Itakozakura	2-5	\N
572	202609	Jk11w	Kotoishida	2-5	\N
562	202609	Jk6w	Kokubo	3-4	\N
530	202609	Jd90w	Sumiyoshi	4-3	\N
501	202609	Jd76e	Hokuyozan	4-3	\N
468	202609	Jd59w	Fujinoteru	2-5	\N
457	202609	Jd54e	Daitengu	4-3	\N
434	202609	Jd42w	Ojiyama	4-3	\N
395	202609	Jd23e	Hamadayama	4-3	\N
350	202609	Sd80w	Shimanishiki	3-4	\N
335	202609	Sd73e	Seido	4-3	\N
324	202609	Sd67w	Dewanojo	3-4	\N
311	202609	Sd61e	Tsugunohana	3-4	\N
251	202609	Sd31e	Fujiazuma	2-5	\N
227	202609	Sd19e	Dairinzan	4-3	\N
218	202609	Sd14w	Tenshoma	4-3	\N
209	202609	Sd10e	Agora	2-5	\N
208	202609	Sd9w	Rakanji	3-4	\N
195	202609	Sd3e	Hakugetsuro	5-2	\N
180	202609	Ms55w	Oyamatoumi	4-3	\N
163	202609	Ms47e	Kotetsu	1-6	\N
160	202609	Ms45w	Honoikazuchi	4-3	\N
97	202609	Ms14e	Akua	2-5	\N
88	202609	Ms9w	Kamito	1-6	\N
13	202609	M2w	Yoshinofuji	9-6	\N
505	202609	Jd78e	Shibuya	2-5	\N
493	202609	Jd72e	Watatani	2-5	\N
479	202609	Jd65e	Tomimaru	2-5	\N
425	202609	Jd38e	Ai	3-4	\N
417	202609	Jd34e	Chiyotsurugi	2-5	\N
398	202609	Jd24w	Chiyotaisei	3-4	\N
367	202609	Jd9e	Goseimaru	2-5	\N
333	202609	Sd72e	Keiga	2-5	\N
294	202609	Sd52w	Shunta	2-5	\N
299	202609	Sd55e	Daishimatsu	2-5	\N
265	202609	Sd38e	Kotakiyama	2-5	\N
248	202609	Sd29w	Fujinoshin	2-5	\N
232	202609	Sd21w	Goosho	4-3	\N
214	202609	Sd12w	Hodaka	2-5	\N
186	202609	Ms58w	Nionoumi	2-5	\N
151	202609	Ms41e	Tsurubayashi	3-4	\N
144	202609	Ms37w	Hogasho	2-5	\N
106	202609	Ms18w	Tokunomusashi	1-6	\N
86	202609	Ms8w	Daiyusho	2-5	\N
76	202609	Ms3w	Tochikodai	3-4	\N
42	202609	M17e	Shonannoumi	3-12	\N
31	202609	M11w	Shodai	3-12	\N
21	202609	M6w	Ichiyamamoto	4-11	\N
581	202609	Jk16e	Togyokuko	3-1-3	\N
580	202609	Jk15w	Wakaonehara	3-1-3	\N
556	202609	Jk3w	Chiyooume	1-6	\N
552	202609	Jk1w	Sadanojo	2-5	\N
524	202609	Jd87w	Toranomaru	2-5	\N
463	202609	Jd57e	Chiyoaoi	3-4	\N
445	202609	Jd48e	Takatairiku	2-5	\N
391	202609	Jd21e	Shuji	2-5	\N
341	202609	Sd76e	Kazekodai	1-6	\N
153	202609	Ms42e	Higonomaru	1-6	\N
117	202609	Ms24e	Hananoumi	3-4	\N
592	202609	Jk21w	Terunosato	3-4	\N
534	202609	Jd92w	Seiseigo	3-4	\N
520	202609	Jd85w	Ikazuchiarata	1-6	\N
472	202609	Jd61w	Sanukiryu	3-4	\N
437	202609	Jd44e	Sato	2-5	\N
381	202609	Jd16e	Naniwamusashi	1-6	\N
375	202609	Jd13e	Buomaru	2-5	\N
320	202609	Sd65w	Dairaido	1-6	\N
315	202609	Sd63e	Inaba	3-4	\N
234	202609	Sd22w	Yago	3-4	\N
201	202609	Sd6e	Gonowaka	2-5	\N
167	202609	Ms49e	Kirinryu	2-5	\N
131	202609	Ms31e	Kakueizan	3-4	\N
74	202609	Ms2w	Himukamaru	2-5	\N
198	202609	Sd4w	Araoyama	2-5	\N
565	202609	Jk8e	Chiyoshinzan	1-6	\N
500	202609	Jd75w	Sachinoyama	2-5	\N
454	202609	Jd52w	Azumanami	1-6	\N
358	202609	Jd4w	Goto	2-5	\N
276	202609	Sd43w	Tsukioka	1-6	\N
221	202609	Sd16e	Toshoyama	1-6	\N
138	202609	Ms34w	Dewataikai	2-5	\N
94	202609	Ms12w	Kyokumizuno	2-5	\N
583	202609	Jk17e	Anzakura	1-0-6	\N
578	202609	Jk14w	Somanoshin	1-1-5	\N
541	202609	Jd96e	Kotodaigo	1-0-6	\N
408	202609	Jd29w	Tochikasuga	1-6	\N
261	202609	Sd36e	Chiyoyamato	1-6	\N
177	202609	Ms54e	Kototaiko	1-6	\N
575	202607	Jd86w	Higonoryu	0-7	\N
560	202607	Jd65w	Kotofuno	0-2-5	\N
550	202607	Jd41e	Tsurunofuji	0-7	\N
332	202607	Sd21w	Koki	0-1-6	\N
292	202607	Sd1w	Naya	0-1-6	\N
164	202607	Ms12e	Shohoryu	0-1-6	\N
73	202607	J5w	Oshoumi	0-5-10	\N
592	202607	Jk3e	Terunosato	0-7	\N
432	202607	Sd71w	Kenshin	0-7	\N
363	202607	Sd37e	Yokomaru	0-5-2	\N
331	202607	Sd11e	Hokutoryu	0-1-6	\N
228	202607	Ms44w	Seiyu	0-7	\N
190	202607	Ms25e	Chiyotora	0-4-3	\N
593	202607	Mz	Tadokoro	0-3	\N
542	202609	Jd96w	Hara	0-7	\N
385	202609	Jd18e	Harimao	0-2-5	\N
343	202609	Sd77e	Kaiyuma	0-7	\N
272	202609	Sd41w	Oshozan	0-2-5	\N
242	202609	Sd26w	Tokazan	0-1-6	\N
111	202609	Ms21e	Tochiseiryu	0-7	\N
579	202609	Jk15e	Honda	0-7	\N
485	202609	Jd68e	Minami	0-7	\N
309	202609	Sd60e	Asasorai	0-3-4	\N
285	202609	Sd48e	Sawada	0-3-4	\N
600	202609	Mz	Hajime	0-3	\N
\.


--
-- Data for Name: rikishi; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.rikishi (rikishi_id, current_rank, base_romanization, heya, shusshin, birth_date, hatsu, height_weight) FROM stdin;
1	Y1e	9nosato	Nishonoseki	Ishikawa	07.06.2000	2023.05	192 cm 191 kg
2	Y1w	H6sh6ry5	Tatsunami	Mongolia	22.05.1999	2017.11	188 cm 150 kg
3	O1e	Kirishima	Otowayama	Mongolia	24.04.1996	2015.03	186 cm 147 kg
4	O1w	Kotozakura	Sadogatake	Chiba	19.11.1997	2015.11	189 cm 179 kg
5	O2e	Aonishiki	Ajigawa	Ukraine	23.03.2004	2023.07	182 cm 138 kg
6	S1e	Atamifuji	Isegahama	Shizuoka	03.09.2002	2020.11	186 cm 180 kg
7	S1w	Fujinokawa	Isenoumi	Kyoto	22.02.2005	2023.01	176 cm 117 kg
8	K1e	Hakunofuji	Isegahama	Tottori	22.08.2003	2023.01	181 cm 159 kg
9	K1w	Daieish6	Oitekaze	Saitama	10.11.1993	2012.01	182 cm 166 kg
10	M1e	Kotosh6h6	Sadogatake	Chiba	26.08.1999	2017.11	190 cm 167 kg
11	M1w	Kotoeih6	Sadogatake	Chiba	08.07.2003	2022.01	184 cm 140 kg
12	M2e	Takayasu	Tagonoura	Ibaraki	28.02.1990	2005.03	188 cm 176 kg
13	M2w	Yoshinofuji	Isegahama	Kumamoto	25.06.2001	2024.05	183 cm 151 kg
14	M3e	G6noyama	Takekuma	Osaka	07.04.1998	2021.03	178 cm 161 kg
15	M3w	Churanoumi	Kise	Okinawa	06.05.1993	2016.03	178 cm 149 kg
16	M4e	Takanosh6	Minatogawa	Chiba	14.11.1994	2010.03	184 cm 171 kg
17	M4w	Fujiry6ga	Fujishima	Aichi	27.02.2003	2025.03	180 cm 181 kg
18	M5e	R6ga	Futagoyama	Russia	02.03.1999	2018.09	184 cm 156 kg
19	M5w	6sh6ma	Naruto	Mongolia	09.04.1997	2021.09	190 cm 166 kg
20	M6e	Asanoyama	Takasago	Toyama	01.03.1994	2016.03	188 cm 165 kg
21	M6w	Ichiyamamoto	Hanaregoma	Hokkaido	01.10.1993	2017.01	188 cm 154 kg
22	M7e	Fujiseiun	Fujishima	Kumamoto	05.12.1997	2021.03	185 cm 143 kg
23	M7w	Nishikifuji	Isegahama	Aomori	22.07.1996	2016.09	184 cm 150 kg
24	M8e	Takerufuji	Isegahama	Aomori	09.04.1999	2022.09	184 cm 151 kg
25	M8w	Hiradoumi	Sakaigawa	Nagasaki	20.04.2000	2016.03	178 cm 137 kg
26	M9e	Ura	Kise	Osaka	22.06.1992	2015.03	175 cm 139 kg
27	M9w	Shishi	Ikazuchi	Ukraine	16.01.1997	2020.01	193 cm 164 kg
28	M10e	6h6	Otake	Tokyo	14.02.2000	2018.01	190 cm 178 kg
29	M10w	Kinb6zan	Kise	Kazakhstan	24.06.1997	2021.09	195 cm 178 kg
30	M11e	Wakamotoharu	Arashio	Fukushima	05.10.1993	2011.11	187 cm 147 kg
31	M11w	Sh6dai	Tokitsukaze	Kumamoto	05.11.1991	2014.03	184 cm 172 kg
32	M12e	Wakatakakage	Arashio	Fukushima	06.12.1994	2017.03	183 cm 136 kg
33	M12w	Asahakury5	Takasago	Mongolia	08.01.1999	2022.11	182 cm 145 kg
34	M13e	Asak6ry5	Takasago	Osaka	24.09.1998	2021.05	178 cm 123 kg
35	M13w	Abi	Shikoroyama	Saitama	04.05.1994	2013.05	188 cm 167 kg
36	M14e	Tobizaru	Oitekaze	Tokyo	24.04.1992	2015.01	173 cm 135 kg
37	M14w	Chiyosh6ma	Kokonoe	Mongolia	20.07.1991	2009.05	184 cm 138 kg
38	M15e	Asasuiry5	Takasago	Osaka	09.08.2000	2024.07	172 cm 113 kg
39	M15w	Tokihayate	Tokitsukaze	Miyagi	25.08.1996	2019.03	179 cm 136 kg
40	M16e	Wakanosh6	Minatogawa	Tochigi	22.08.2003	2022.01	177 cm 139 kg
41	M16w	Toshinofuji	Isegahama	Mongolia	24.08.2000	2024.01	195 cm 133 kg
42	M17e	Sh6nannoumi	Takadagawa	Kanagawa	08.04.1998	2014.03	194 cm 181 kg
43	J1e	Dewanory5	Dewanoumi	Mongolia	07.03.2001	2019.09	180 cm 152 kg
44	J1w	Kyokukaiy5	Oshima	Mongolia	04.04.2000	2023.09	182 cm 153 kg
45	J2e	Daiseizan	Arashio	China	22.05.2000	2021.11	192 cm 164 kg
46	J2w	Kazuma	Kise	Osaka	12.11.2001	2024.07	185 cm 194 kg
47	J3e	Tamawashi	Kataonami	Mongolia	16.11.1984	2004.01	188 cm 181 kg
48	J3w	6nokatsu	Onomatsu	Mongolia	05.05.2000	2023.09	185 cm 168 kg
49	J4e	Kazeken6	Oshiogawa	Ehime	04.06.1999	2022.03	185 cm 154 kg
50	J4w	Mitakeumi	Dewanoumi	Nagano	25.12.1992	2015.03	182 cm 170 kg
51	J5e	Sadanoumi	Sakaigawa	Kumamoto	11.05.1987	2003.03	182 cm 137 kg
52	J5w	Arashifuji	Isegahama	Fukuoka	12.10.2004	2024.03	170 cm 114 kg
53	J6e	Kitanowaka	Hakkaku	Yamagata	12.11.2000	2019.03	191 cm 156 kg
54	J6w	Shirokuma	Nishonoseki	Fukushima	25.05.1999	2022.05	186 cm 167 kg
55	J7e	Midorifuji	Isegahama	Shizuoka	30.08.1996	2016.09	174 cm 114 kg
56	J7w	Tomokaze	Nakamura	Kanagawa	02.12.1994	2017.05	185 cm 181 kg
57	J8e	Ry5den	Takadagawa	Yamanashi	10.11.1990	2006.03	189 cm 159 kg
58	J8w	Hatsuyama	Tamanoi	Tokyo	05.11.1999	2022.03	194 cm 142 kg
59	J9e	Enh6	Isegahama	Ishikawa	18.10.1994	2017.03	167 cm 101 kg
60	J9w	T6hakury5	Tamanoi	Tokyo	17.04.1996	2019.05	181 cm 133 kg
61	J10e	Nabatame	Futagoyama	Tochigi	22.02.2002	2020.01	177 cm 169 kg
62	J10w	Tanji	Arashio	Fukushima	05.06.2006	2022.03	185 cm 133 kg
63	J11e	Kagayaki	Takadagawa	Ishikawa	01.06.1994	2010.03	192 cm 170 kg
64	J11w	Hitoshi	Oitekaze	Tokyo	14.08.1997	2021.05	181 cm 157 kg
65	J12e	Tamash6h6	Kataonami	Mongolia	06.03.1993	2011.07	189 cm 125 kg
66	J12w	Kay6	Nakamura	Okinawa	14.07.1999	2022.05	171 cm 174 kg
67	J13e	Meisei	Tatsunami	Kagoshima	24.07.1995	2011.05	180 cm 155 kg
68	J13w	Tokifud6	Tokitsukaze	Shizuoka	01.08.2003	2019.03	179 cm 172 kg
69	J14e	Tochitaikai	Kasugano	Saitama	12.10.1999	2017.11	193 cm 163 kg
70	J14w	Nishikigi	Isenoumi	Iwate	25.08.1990	2006.03	186 cm 186 kg
71	Ms1e	Nishinory5	Sakaigawa	Osaka	20.08.2000	2018.11	181 cm 132 kg
72	Ms1w	Asahifuji	Isegahama	Mongolia	17.05.2002	2025.09	185 cm 150 kg
73	Ms2e	6sh6umi	Naruto	Ishikawa	12.05.2001	2020.03	184 cm 150 kg
74	Ms2w	Himukamaru	Kise	Miyazaki	30.06.2004	2023.01	173 cm 138 kg
75	Ms3e	Daikish6	Oitekaze	Kagawa	18.08.2000	2019.01	184 cm 156 kg
76	Ms3w	Tochik6dai	Kasugano	Shizuoka	09.01.1999	2017.03	178 cm 128 kg
77	Ms4e	Ry5h6	Otowayama	Kyoto	12.06.2007	2025.07	175 cm 153 kg
78	Ms4w	Ikarigata	Isenoumi	Kyoto	24.02.2007	2025.01	174 cm 124 kg
79	Ms5e	Fujis6dai	Fujishima	Wakayama	27.11.2005	2024.03	182 cm 125 kg
80	Ms5w	9kary5	Tatsunami	Aomori	09.10.2001	2024.05	175 cm 156 kg
81	Ms6e	Fujitensei	Fujishima	Kagoshima	09.01.2007	2025.03	172 cm 143 kg
82	Ms6w	Mud6h6	Otake	Tokyo	18.09.2001	2019.11	185 cm 153 kg
83	Ms7e	K6tokuzan	Arashio	Kanagawa	11.03.1994	2009.09	180 cm 163 kg
84	Ms7w	G6jiny5	Takekuma	Hyogo	24.07.1999	2022.03	189 cm 152 kg
85	Ms8e	Tensh6yama	Tamanoi	Mongolia	18.05.2004	2025.09	197 cm 173 kg
86	Ms8w	Daiy5sh6	Oitekaze	Ehime	06.04.2002	2018.03	175 cm 158 kg
87	Ms9e	Fud6h6	Tokitsukaze	Nagasaki	04.08.2003	2026.03	183 cm 160 kg
88	Ms9w	Kamito	Tatsunami	Nagasaki	19.08.1995	2017.03	178 cm 149 kg
89	Ms10e	Hokutenkai	Onoe	Mongolia	02.02.1999	2019.05	180 cm 138 kg
90	Ms10w	Hakuy6zan	Takadagawa	Yamagata	13.04.1995	2011.05	188 cm 182 kg
91	Ms11e	Tsushimanada	Sakaigawa	Nagasaki	27.06.1993	2016.05	184 cm 137 kg
92	Ms11w	T6shunry5	Tamanoi	Tokyo	16.04.1999	2022.05	174 cm 98 kg
93	Ms12e	Nobehara	Futagoyama	Osaka	09.06.2002	2021.05	178 cm 143 kg
94	Ms12w	Kyokumizuno	Oshima	Toyama	12.03.2004	2022.03	170 cm 146 kg
95	Ms13e	Wakamiyabi	Futagoyama	Kanagawa	20.06.2003	2022.03	185 cm 139 kg
96	Ms13w	Sazanami	Isenoumi	Iwate	31.01.2000	2015.03	182 cm 127 kg
97	Ms14e	Akua	Tatsunami	Ibaraki	06.11.1990	2010.11	185 cm 172 kg
98	Ms14w	Osanai	Takasago	Aomori	01.03.1999	2021.03	177 cm 113 kg
99	Ms15e	Kitadaichi	Tatsunami	Hokkaido	08.07.1998	2014.03	172 cm 152 kg
100	Ms15w	Mita	Futagoyama	Tochigi	13.12.2001	2024.09	172 cm 125 kg
101	Ms16e	Anhibiki	Ajigawa	Aomori	25.11.2005	2023.11	184 cm 139 kg
102	Ms16w	9tsuji	Takadagawa	Hyogo	06.10.2003	2019.03	182 cm 138 kg
103	Ms17e	Tochimusashi	Kasugano	Saitama	11.01.1999	2021.03	184 cm 173 kg
104	Ms17w	Gy6toku	Tamanoi	Tokyo	22.10.2002	2025.05	178 cm 143 kg
105	Ms18e	9mori	Oitekaze	Ishikawa	09.07.2003	2026.05	185 cm 120 kg
106	Ms18w	Tokunomusashi	Musashigawa	Kagoshima	25.07.2000	2016.05	191 cm 140 kg
107	Ms19e	K6seiry5	Otowayama	Tokyo	11.09.2000	2025.03	173 cm 120 kg
108	Ms19w	Shimanoumi	Kise	Mie	11.07.1989	2012.05	177 cm 162 kg
109	Ms20e	Takakento	Minatogawa	Kumamoto	10.02.1996	2014.01	179 cm 165 kg
110	Ms20w	G6noumi	Takekuma	Shiga	19.05.2004	2023.01	175 cm 135 kg
111	Ms21e	Tochiseiry5	Kasugano	Gifu	26.04.1995	2014.03	174 cm 142 kg
112	Ms21w	Daik6sh6	Oitekaze	Kagawa	21.02.2002	2024.03	188 cm 160 kg
113	Ms22e	Nihonyanagi	Onomatsu	Tokyo	31.05.2000	2019.11	176 cm 172 kg
114	Ms22w	Mineyaiba	Shikoroyama	Saitama	26.03.1999	2019.03	189 cm 151 kg
115	Ms23e	Ryush6	Oitekaze	Kumamoto	01.10.2002	2025.07	185 cm 122 kg
116	Ms23w	Kaiseij6	Asakayama	Aichi	02.07.1998	2014.03	179 cm 122 kg
117	Ms24e	Hananoumi	Nishonoseki	Tokyo	15.04.2003	2022.01	173 cm 145 kg
118	Ms24w	Obara	Asakayama	Kanagawa	06.07.1999	2015.03	189 cm 158 kg
119	Ms25e	Hanahibiki	Sakaigawa	Kumamoto	29.05.2002	2025.05	180 cm 134 kg
120	Ms25w	Inami	Onoe	Kagoshima	22.08.2000	2024.01	190 cm 146 kg
121	Ms26e	Kazenoumi	Oshiogawa	Mongolia	29.01.2003	2022.09	183 cm 162 kg
122	Ms26w	Uzumasa	Isenoumi	Kyoto	29.10.2008	2024.03	183 cm 123 kg
123	Ms27e	Kaki	Oitekaze	Ishikawa	16.05.2002	2025.05	190 cm 132 kg
124	Ms27w	Kaig6	Asakayama	Kagoshima	11.09.2002	2018.03	183 cm 155 kg
125	Ms28e	G6seizan	Takekuma	Mongolia	30.07.2005	2024.05	184 cm 143 kg
126	Ms28w	Kurohimeyama	Sakaigawa	Niigata	24.01.2002	2018.05	183 cm 127 kg
127	Ms29e	Awanokuni	Takadagawa	Chiba	18.05.2000	2019.01	180 cm 176 kg
128	Ms29w	Kaish6	Asakayama	Aichi	28.01.1995	2013.03	180 cm 155 kg
129	Ms30e	Mienofuji	Isegahama	Mie	07.09.2002	2021.05	179 cm 173 kg
130	Ms30w	Kaishin	Tagonoura	Aomori	25.09.2001	2017.03	184 cm 166 kg
131	Ms31e	Kakueizan	Otowayama	Toyama	23.01.2003	2025.05	184 cm 170 kg
132	Ms31w	Gyoku6zan	Naruto	Aichi	20.06.2003	2022.03	183 cm 182 kg
133	Ms32e	Tatsubayama	Tokitsukaze	Mongolia	29.06.2005	2025.05	188 cm 156 kg
134	Ms32w	Mikazuchiyama	Shikoroyama	Ibaraki	04.02.2005	2020.03	173 cm 150 kg
135	Ms33e	Hananofuji	Isegahama	Kumamoto	10.04.1999	2022.09	173 cm 117 kg
136	Ms33w	Shimazuumi	Hanaregoma	Kagoshima	18.05.1996	2012.03	175 cm 155 kg
137	Ms34e	9hata	Tokitsukaze	Miyagi	24.10.1996	2014.11	186 cm 162 kg
138	Ms34w	Dewataikai	Dewanoumi	Okinawa	12.11.1996	2012.03	186 cm 124 kg
139	Ms35e	Daimasakari	Oitekaze	Saitama	01.05.2005	2024.01	169 cm 145 kg
140	Ms35w	Tochimaru	Kasugano	Tokyo	26.08.1992	2011.05	171 cm 155 kg
141	Ms36e	An9sh6	Ajigawa	Miyagi	02.03.2005	2023.05	174 cm 161 kg
142	Ms36w	Satorufuji	Isegahama	Shizuoka	29.05.2004	2023.01	178 cm 167 kg
143	Ms37e	Haruyama	Onoe	Kagoshima	03.06.2000	2023.03	181 cm 136 kg
144	Ms37w	H6gash6	Tokitsukaze	Ishikawa	07.11.2002	2021.03	179 cm 202 kg
145	Ms38e	6sh6ry5	Naruto	Osaka	22.04.1996	2019.05	178 cm 161 kg
146	Ms38w	Yonezawary5	Sakaigawa	Yamagata	28.03.2005	2024.05	189 cm 132 kg
147	Ms39e	6yamada	Naruto	Akita	19.05.1999	2022.05	180 cm 92 kg
148	Ms39w	Nishiomoto	Nakamura	Fukuoka	24.10.2004	2020.03	182 cm 170 kg
149	Ms40e	Yabugasaki	Yamahibiki	Hyogo	10.10.2006	2025.05	180 cm 163 kg
150	Ms40w	T6seiry5	Tamanoi	Fukuoka	05.07.1999	2022.01	184 cm 141 kg
151	Ms41e	Tsurubayashi	Kise	Kumamoto	31.12.1993	2009.03	180 cm 137 kg
152	Ms41w	Asanory5	Takasago	Ishikawa	10.09.1997	2020.03	181 cm 133 kg
153	Ms42e	Higonomaru	Kise	Kumamoto	19.12.2004	2023.03	185 cm 139 kg
154	Ms42w	Aratakayama	Minatogawa	Osaka	23.10.2003	2019.03	177 cm 162 kg
155	Ms43e	Asonoyama	Sakaigawa	Kumamoto	09.11.1999	2018.01	176 cm 165 kg
156	Ms43w	Asagyokusei	Takasago	Mie	29.05.1993	2016.01	181 cm 138 kg
157	Ms44e	Tend6zan	Fujishima	Shizuoka	01.12.2001	2020.01	181 cm 164 kg
158	Ms44w	Shiroma	Onoe	Okinawa	16.05.2000	2023.03	180 cm 170 kg
159	Ms45e	Tokitenran	Tokitsukaze	Aomori	27.11.2001	2024.03	172 cm 118 kg
160	Ms45w	Honoikazuchi	Ikazuchi	Kanagawa	16.07.2003	2026.05	190 cm 163 kg
161	Ms46e	Tenr6sei	Shikoroyama	Mongolia	15.09.2006	2024.11	186 cm 118 kg
162	Ms46w	Kitaharima	Yamahibiki	Hyogo	28.07.1986	2002.03	181 cm 131 kg
163	Ms47e	Kotetsu	Otake	Mie	10.08.2001	2020.03	181 cm 175 kg
164	Ms47w	Sh6h6ry5	Tokitsukaze	Akita	12.10.1996	2014.09	171 cm 148 kg
165	Ms48e	Kaida	Kasugano	Oita	03.08.2007	2026.03	192 cm 158 kg
166	Ms48w	Hamayutaka	Tokitsukaze	Kanagawa	17.11.1995	2011.05	183 cm 136 kg
167	Ms49e	Kirinry5	Nishonoseki	Tokyo	21.12.2001	2020.01	175 cm 112 kg
168	Ms49w	Wakanofuji	Kasugano	Mongolia	15.04.2001	2025.11	180 cm 125 kg
169	Ms50e	Takahara	Futagoyama	Kanagawa	22.03.2007	2025.07	178 cm 119 kg
170	Ms50w	Ry5ji	Onomatsu	Kanagawa	26.11.2004	2023.03	187 cm 112 kg
171	Ms51e	Higonoumi	Kise	Kumamoto	17.08.1999	2015.03	182 cm 133 kg
172	Ms51w	Shimizuumi	Sakaigawa	Kochi	24.05.2001	2024.05	176 cm 120 kg
173	Ms52e	Ienoshima	Yamahibiki	Hyogo	22.08.2003	2019.03	181 cm 159 kg
174	Ms52w	Okada	Takadagawa	Shimane	11.05.2002	2024.11	172 cm 163 kg
175	Ms53e	Yumenofuji	Isegahama	Ehime	02.02.2008	2023.03	183 cm 136 kg
176	Ms53w	Kazemitsuki	Oshiogawa	Iwate	27.09.2006	2025.09	175 cm 125 kg
177	Ms54e	Kototaik6	Sadogatake	Chiba	13.06.2001	2022.11	178 cm 168 kg
178	Ms54w	Kiyonoumi	Tamanoi	Nagano	21.08.1996	2014.11	180 cm 176 kg
179	Ms55e	Kiyota	Dewanoumi	Fukushima	04.08.2003	2019.03	179 cm 125 kg
180	Ms55w	9yamatoumi	Yamahibiki	Saitama	25.06.1999	2015.03	179 cm 132 kg
181	Ms56e	Ikazuchid6	Ikazuchi	Saitama	18.03.2005	2022.05	183 cm 96 kg
182	Ms56w	Ieshima	Yamahibiki	Hyogo	26.01.2005	2020.03	176 cm 150 kg
183	Ms57e	Imamura	Nishonoseki	Hyogo	12.09.2005	2024.03	180 cm 121 kg
184	Ms57w	Tochinobori	Kasugano	Ishikawa	01.09.1993	2009.03	182 cm 131 kg
185	Ms58e	Rinko	Nishonoseki	Nagano	04.07.2006	2022.03	173 cm 121 kg
186	Ms58w	Nionoumi	Yamahibiki	Shiga	16.12.1986	2002.03	173 cm 154 kg
187	Ms59e	Sadanohikari	Sakaigawa	Mongolia	31.12.1995	2014.03	187 cm 140 kg
188	Ms59w	Denuma	Futagoyama	Kanagawa	07.02.2001	2019.03	178 cm 167 kg
189	Ms60e	Kototsubasa	Sadogatake	Aichi	23.02.1992	2007.03	177 cm 132 kg
190	Ms60w	Chiyotora	Kokonoe	Saga	15.04.2003	2019.05	176 cm 133 kg
191	Sd1e	Kanp5zan	Nakamura	Akita	16.11.1993	2012.01	184 cm 141 kg
192	Sd1w	Seigo	Shikoroyama	Osaka	25.12.1998	2017.03	180 cm 156 kg
193	Sd2e	Marush6	Naruto	Niigata	09.09.2000	2019.05	175 cm 149 kg
194	Sd2w	Sh6sei	Nakamura	Oita	06.02.2008	2026.01	175 cm 156 kg
195	Sd3e	Hakugetsur6	Asahiyama	Mongolia	29.10.2001	2026.01	176 cm 130 kg
196	Sd3w	Okinohama	Hakkaku	Shimane	25.06.1997	2013.03	183 cm 159 kg
197	Sd4e	G6nosh6	Takekuma	Aomori	09.04.2006	2024.11	185 cm 140 kg
198	Sd4w	Araoyama	Onomatsu	Tokyo	12.12.2000	2019.05	175 cm 139 kg
199	Sd5e	Asak6ki	Takasago	Hyogo	19.12.1990	2009.03	186 cm 130 kg
200	Sd5w	Kassh6	Yamahibiki	Hyogo	22.10.2002	2021.03	175 cm 134 kg
201	Sd6e	G6nowaka	Takekuma	Saitama	15.11.2004	2022.11	177 cm 126 kg
202	Sd6w	Kyokutend6	Oshima	Chiba	21.07.2005	2024.01	177 cm 169 kg
203	Sd7e	Kiyonohana	Dewanoumi	Fukushima	23.07.2005	2021.03	177 cm 103 kg
204	Sd7w	Zuitenry5	Sakaigawa	Gifu	02.12.2005	2021.03	178 cm 131 kg
205	Sd8e	Hinatary5	Musashigawa	Miyazaki	23.05.1999	2018.01	178 cm 114 kg
206	Sd8w	Kazeeidai	Oshiogawa	Saitama	05.07.2004	2022.11	182 cm 109 kg
207	Sd9e	Kawamura	Naruto	Mie	03.09.2001	2018.05	180 cm 129 kg
208	Sd9w	Rakanji	Nishonoseki	Oita	03.01.2004	2022.03	177 cm 129 kg
209	Sd10e	Ag6ra	Ajigawa	Gifu	06.08.1999	2023.01	184 cm 154 kg
210	Sd10w	Kotodaishin	Sadogatake	Gifu	01.03.2001	2019.01	187 cm 149 kg
211	Sd11e	Oginohama	Dewanoumi	Kanagawa	27.10.1994	2010.03	180 cm 157 kg
212	Sd11w	Izumifuji	Isegahama	Osaka	06.07.2006	2022.03	187 cm 138 kg
213	Sd12e	Yamat6	Dewanoumi	Gifu	13.08.2003	2022.03	181 cm 74 kg
214	Sd12w	Hodaka	Onoe	Kumamoto	09.08.2000	2019.01	168 cm 135 kg
215	Sd13e	Miyanokaze	Nakamura	Okinawa	30.01.1999	2021.05	172 cm 121 kg
216	Sd13w	Kiry5k6	Tatsunami	Chiba	31.10.2002	2021.05	177 cm 138 kg
217	Sd14e	S6ma	Futagoyama	Tochigi	03.09.2004	2023.03	178 cm 142 kg
218	Sd14w	Tensh6ma	Arashio	Miyazaki	18.06.2002	2018.03	184 cm 137 kg
219	Sd15e	Wakaikazuchi	Ikazuchi	Oita	09.02.2007	2024.11	184 cm 104 kg
220	Sd15w	Chiyoraizan	Kokonoe	Wakayama	21.06.1987	2006.03	189 cm 150 kg
221	Sd16e	T6sh6yama	Tamanoi	Chiba	07.01.1998	2013.03	182 cm 153 kg
222	Sd16w	Akiyoshi	Onomatsu	Iwate	03.09.2001	2020.07	175 cm 170 kg
223	Sd17e	Suyama	Kise	Saitama	23.09.1997	2022.05	182 cm 116 kg
224	Sd17w	Aron	Nakamura	Kanagawa	07.01.2003	2021.03	185 cm 161 kg
225	Sd18e	Kisenoumi	Kise	Chiba	12.04.2001	2019.03	183 cm 145 kg
226	Sd18w	Sh6ry5	Otowayama	Nagano	17.04.2005	2024.03	190 cm 138 kg
227	Sd19e	Dairinzan	Arashio	Aichi	17.09.2003	2022.03	182 cm 148 kg
228	Sd19w	Seiy5	Hidenoyama	Fukuoka	30.04.2005	2024.03	172 cm 127 kg
229	Sd20e	Kyoda	Futagoyama	Kanagawa	04.02.2003	2020.11	176 cm 153 kg
230	Sd20w	Chiyotaih6	Kokonoe	Yamaguchi	01.08.2001	2017.03	173 cm 158 kg
231	Sd21e	Daihish6	Oitekaze	Ehime	08.11.2003	2019.03	183 cm 160 kg
232	Sd21w	G66sh6	Naruto	Chiba	06.06.2002	2021.01	169 cm 137 kg
233	Sd22e	Hamanoumi	Tokitsukaze	Kanagawa	10.12.2001	2017.03	186 cm 171 kg
234	Sd22w	Yago	Oshiogawa	Hokkaido	08.07.1994	2017.05	188 cm 177 kg
235	Sd23e	Akitoba	Minato	Aichi	02.08.1999	2015.03	173 cm 125 kg
236	Sd23w	Haku6nada	Yamahibiki	Hyogo	29.07.2000	2019.03	188 cm 160 kg
237	Sd24e	Sh6ji	Musashigawa	Akita	25.08.1994	2017.07	191 cm 139 kg
238	Sd24w	Bush6zan	Fujishima	Ibaraki	06.12.1995	2014.01	171 cm 175 kg
239	Sd25e	Tosamidori	Onomatsu	Kochi	11.05.1996	2015.07	181 cm 155 kg
240	Sd25w	H6sh5zan	Naruto	Chiba	09.08.1997	2020.07	173 cm 165 kg
241	Sd26e	Furuta	Nishonoseki	Hiroshima	14.11.2000	2024.07	178 cm 102 kg
242	Sd26w	T6kazan	Tamanoi	Miyagi	15.01.2004	2019.03	183 cm 132 kg
243	Sd27e	Daishinkai	Otake	Niigata	25.04.2000	2019.03	175 cm 133 kg
244	Sd27w	Tokikenry5	Tokitsukaze	Oita	16.02.2000	2022.03	175 cm 101 kg
245	Sd28e	Akinoyama	Takadagawa	Hiroshima	30.11.1992	2008.03	177 cm 213 kg
246	Sd28w	Shironoryu	Sakaigawa	Tottori	02.04.2005	2025.03	172 cm 146 kg
247	Sd29e	Yoshiyasu	Kise	Gifu	12.05.1994	2017.03	189 cm 125 kg
248	Sd29w	Fujinoshin	Fujishima	Saitama	19.12.2004	2022.11	178 cm 137 kg
249	Sd30e	Kaishinmaru	Asakayama	Osaka	14.09.1998	2014.03	170 cm 149 kg
250	Sd30w	Musubiyama	Hanaregoma	Tokyo	31.03.2006	2024.05	189 cm 124 kg
251	Sd31e	Fujiazuma	Tamanoi	Tokyo	19.04.1987	2003.03	180 cm 158 kg
252	Sd31w	Awanoumi	Naruto	Hyogo	02.11.1998	2018.05	186 cm 138 kg
253	Sd32e	Sekish6ry5	Sakaigawa	Fukuoka	19.09.2007	2025.11	172 cm 83 kg
254	Sd32w	Kazuto	Tatsunami	Kanagawa	13.12.2003	2022.05	176 cm 115 kg
255	Sd33e	Shunrai	Tatsunami	Chiba	10.04.2005	2021.05	180 cm 134 kg
256	Sd33w	Daigoyama	Isenoumi	Kyoto	17.08.2006	2023.09	181 cm 129 kg
257	Sd34e	Harunishiki	Asahiyama	Ibaraki	17.07.2000	2017.09	181 cm 126 kg
258	Sd34w	Suzunofuji	Isegahama	Shizuoka	07.06.2005	2024.01	182 cm 133 kg
259	Sd35e	Teraosh6	Shikoroyama	Yamaguchi	24.03.2005	2020.03	176 cm 166 kg
260	Sd35w	Chiyono6	Kokonoe	Kagoshima	29.05.1991	2010.03	179 cm 142 kg
261	Sd36e	Chiyoyamato	Kokonoe	Aichi	16.02.2001	2020.07	181 cm 156 kg
262	Sd36w	Yurikish6	Minatogawa	Tokyo	02.09.2001	2017.09	168 cm 153 kg
263	Sd37e	Nishikikuni	Shibatayama	Yamaguchi	25.05.2000	2019.03	180 cm 152 kg
264	Sd37w	Kobayashi	Kasugano	Saitama	07.05.2004	2023.01	178 cm 139 kg
265	Sd38e	Kotakiyama	Futagoyama	Tochigi	09.01.2003	2018.03	184 cm 138 kg
266	Sd38w	Ama6	Nishonoseki	Hyogo	24.10.2002	2021.03	182 cm 136 kg
267	Sd39e	Taniguchi	Nishonoseki	Hyogo	03.08.2005	2021.03	169 cm 146 kg
268	Sd39w	Sachinofuji	Isegahama	Saitama	06.03.2006	2022.07	169 cm 84 kg
269	Sd40e	Ikazuchihayate	Ikazuchi	Oita	28.04.2006	2024.11	186 cm 90 kg
270	Sd40w	6ka	Minato	Saitama	03.03.1993	2011.05	190 cm 166 kg
271	Sd41e	Kuranofuji	Isegahama	Fukuoka	09.06.1998	2014.03	171 cm 162 kg
272	Sd41w	6sh6zan	Naruto	Yamanashi	11.05.2000	2016.03	168 cm 131 kg
273	Sd42e	Takash6ki	Minatogawa	Aichi	09.12.2005	2021.03	192 cm 153 kg
274	Sd42w	Kyokutairy5	Oshima	Hokkaido	22.01.2006	2024.01	176 cm 137 kg
275	Sd43e	Chiyonokatsu	Kokonoe	Okinawa	13.04.1994	2013.03	177 cm 132 kg
276	Sd43w	Tsukioka	Futagoyama	Saitama	23.01.2005	2020.03	168 cm 108 kg
277	Sd44e	Asakiry5	Takasago	Mie	22.06.2002	2021.03	169 cm 89 kg
278	Sd44w	Ebisumaru	Takadagawa	Hyogo	31.05.1991	2007.03	180 cm 134 kg
279	Sd45e	Churafuji	Isegahama	Okinawa	10.04.2001	2017.03	176 cm 129 kg
280	Sd45w	Kiyonoyama	Dewanoumi	Fukushima	24.12.2007	2023.03	176 cm 97 kg
281	Sd46e	Kojikara	Tagonoura	Tochigi	15.06.2002	2018.03	183 cm 151 kg
282	Sd46w	Asazenshin	Takasago	Niigata	22.06.1995	2018.03	183 cm 117 kg
283	Sd47e	G6hakuun	Takekuma	Hyogo	22.03.2005	2022.11	173 cm 135 kg
284	Sd47w	Kazey5ki	Oshiogawa	Ehime	27.10.2004	2023.03	167 cm 135 kg
285	Sd48e	Sawada	Sakaigawa	Saitama	23.07.2007	2026.07	172 cm 137 kg
286	Sd48w	Kawazoe	Ajigawa	Kumamoto	08.04.2003	2026.03	170 cm 152 kg
287	Sd49e	Wakaterumoto	Shikoroyama	Yamaguchi	21.01.1999	2017.01	186 cm 136 kg
288	Sd49w	Kitanosh6	Hanaregoma	Fukui	18.01.2003	2022.11	192 cm 121 kg
289	Sd50e	Sunasaka	Takasago	Fukuoka	13.10.2006	2025.01	175 cm 137 kg
290	Sd50w	Takanory5	Tagonoura	Fukuoka	03.09.2004	2020.03	171 cm 149 kg
291	Sd51e	Fujis6	Nishonoseki	Kochi	14.10.2004	2023.03	186 cm 140 kg
292	Sd51w	Naya	Otake	Tokyo	10.01.1998	2020.03	185 cm 156 kg
293	Sd52e	Wakenokaze	Nakamura	Okayama	28.09.1993	2016.05	181 cm 173 kg
294	Sd52w	Shunta	Futagoyama	Tochigi	06.01.2010	2025.03	177 cm 139 kg
295	Sd53e	Tenei	Takadagawa	Osaka	11.10.1999	2017.11	177 cm 147 kg
296	Sd53w	Sekimoto	Onomatsu	Chiba	05.08.2005	2024.03	165 cm 108 kg
297	Sd54e	Nakazawa	Kise	Tokyo	13.09.2007	2026.03	177 cm 129 kg
298	Sd54w	Tokinohira	Tokitsukaze	Iwate	08.04.1999	2018.05	180 cm 155 kg
299	Sd55e	Daishimatsu	Onomatsu	Chiba	07.05.2003	2022.03	176 cm 171 kg
300	Sd55w	Kaihiry5	Asakayama	Tokyo	17.10.2001	2020.03	182 cm 114 kg
301	Sd56e	Minorufuji	Isegahama	Kanagawa	08.05.2002	2020.11	174 cm 118 kg
302	Sd56w	Fujimusashi	Musashigawa	Saitama	31.03.2005	2020.03	165 cm 122 kg
303	Sd57e	9tsuna	Isenoumi	Fukuoka	01.10.2001	2020.07	175 cm 122 kg
304	Sd57w	Uchima	Nishonoseki	Okinawa	17.09.2009	2025.03	183 cm 158 kg
305	Sd58e	Hokutosakae	Hakkaku	Hokkaido	24.10.1999	2018.03	189 cm 129 kg
306	Sd58w	Shinyashiki	Otake	Saitama	31.01.1998	2013.11	171 cm 106 kg
307	Sd59e	Tokiry5	Tamanoi	Aichi	25.06.1998	2014.03	174 cm 120 kg
308	Sd59w	Fukutsuumi	Hakkaku	Fukuoka	22.04.1993	2010.03	185 cm 114 kg
309	Sd60e	Asas6rai	Takasago	Mie	19.11.1998	2021.03	163 cm 91 kg
310	Sd60w	Takaarashi	Tagonoura	Saitama	28.12.2006	2022.03	175 cm 134 kg
311	Sd61e	Tsugunohana	Onomatsu	Iwate	20.10.1997	2016.03	186 cm 135 kg
312	Sd61w	Sh6ran	Hanaregoma	Aichi	06.12.2003	2022.03	176 cm 106 kg
313	Sd62e	Tsugaruumi	Tamanoi	Chiba	06.04.1996	2012.03	175 cm 102 kg
314	Sd62w	Chiyotaiy6	Kokonoe	Tokyo	17.08.2001	2018.05	179 cm 95 kg
315	Sd63e	Inaba	Onomatsu	Aichi	18.05.2000	2019.03	173 cm 136 kg
316	Sd63w	Hatooka	Kise	Kanagawa	23.02.1994	2016.03	184 cm 146 kg
317	Sd64e	Yutakash6	Sakaigawa	Kagoshima	19.11.1994	2013.03	172 cm 126 kg
318	Sd64w	Kototaih6	Sadogatake	Fukuoka	23.07.2003	2019.03	175 cm 117 kg
319	Sd65e	Tomiyutaka	Tokitsukaze	Toyama	08.07.2000	2019.03	180 cm 138 kg
320	Sd65w	Dairaid6	Takadagawa	Fukuoka	17.04.1980	1996.03	173 cm 151 kg
321	Sd66e	Mihamaumi	Tamanoi	Chiba	29.11.1996	2012.05	173 cm 128 kg
322	Sd66w	Hakuda	Asahiyama	Gunma	28.10.2003	2019.03	181 cm 150 kg
323	Sd67e	Haku6maru	Tokitsukaze	Chiba	27.06.1998	2017.03	172 cm 204 kg
324	Sd67w	Dewanoj6	Dewanoumi	Tochigi	14.12.1993	2012.03	190 cm 252 kg
325	Sd68e	Kototaiga	Sadogatake	Hyogo	21.04.2001	2017.03	182 cm 121 kg
326	Sd68w	Satsumash6	Oitekaze	Kagoshima	06.08.1999	2022.01	184 cm 134 kg
327	Sd69e	Ikazuchiarashi	Ikazuchi	Oita	15.07.2005	2024.03	170 cm 127 kg
328	Sd69w	Kumanory5	Takekuma	Fukuoka	18.03.2003	2021.03	177 cm 108 kg
329	Sd70e	Amakaze	Oshiogawa	Kagawa	07.07.1991	2007.03	184 cm 162 kg
330	Sd70w	Fujinowaka	Fujishima	Tokyo	27.09.1994	2010.05	176 cm 145 kg
331	Sd71e	Hokutory5	Hakkaku	Hokkaido	03.01.1998	2016.03	181 cm 123 kg
332	Sd71w	K6ki	Minato	Aichi	21.10.2003	2019.03	182 cm 157 kg
333	Sd72e	Keiga	Futagoyama	Tochigi	02.09.2007	2023.03	185 cm 126 kg
334	Sd72w	Karino	Naruto	Niigata	13.03.2005	2023.05	184 cm 142 kg
335	Sd73e	Seid6	Minato	Gunma	12.01.1997	2012.03	179 cm 128 kg
336	Sd73w	Masakifuji	Isegahama	Niigata	12.11.2003	2021.11	172 cm 113 kg
337	Sd74e	Nojima	Nishonoseki	Oita	02.04.2007	2026.03	164 cm 98 kg
338	Sd74w	G6seiry5	Takekuma	Aomori	07.08.2002	2021.03	182 cm 114 kg
339	Sd75e	Kikunoshiro	Hidenoyama	Tokyo	04.02.2008	2023.05	180 cm 146 kg
340	Sd75w	Tsukubayama	Tatsunami	Ibaraki	22.11.2001	2020.03	184 cm 145 kg
341	Sd76e	Kazek6dai	Oshiogawa	Chiba	16.03.2007	2025.03	173 cm 130 kg
342	Sd76w	Ry5sei	Kise	Gifu	17.12.2003	2026.03	172 cm 143 kg
343	Sd77e	Kaiy5ma	Asakayama	Tokyo	26.04.2000	2016.05	172 cm 174 kg
344	Sd77w	Asashinj6	Takasago	Aichi	12.02.1998	2016.03	170 cm 128 kg
345	Sd78e	Ry5ma	Hanaregoma	Aichi	24.07.1998	2014.03	181 cm 147 kg
346	Sd78w	Hokutosh5	Hakkaku	Hiroshima	14.01.1994	2012.03	184 cm 135 kg
347	Sd79e	D6g6	Hanaregoma	Hokkaido	26.12.1996	2013.07	178 cm 147 kg
348	Sd79w	Kyokutaiga	Oshima	Hokkaido	28.02.2006	2021.03	170 cm 148 kg
349	Sd80e	Daigozakura	Takadagawa	Okayama	10.12.2008	2024.03	174 cm 128 kg
350	Sd80w	Shimanishiki	Asahiyama	Mie	13.09.2000	2019.03	186 cm 140 kg
351	Jd1e	Akatora	Shikihide	Oita	01.03.1998	2016.03	167 cm 99 kg
352	Jd1w	Anry5kai	Ajigawa	Okinawa	09.11.2005	2023.11	175 cm 92 kg
353	Jd2e	Matsugi	Tagonoura	Ehime	14.03.2005	2020.03	180 cm 100 kg
354	Jd2w	Tenry5yama	Dewanoumi	Shizuoka	12.05.2002	2021.01	167 cm 113 kg
355	Jd3e	Hakury5	Otowayama	Miyazaki	06.11.2005	2024.03	182 cm 145 kg
356	Jd3w	Sui6	Dewanoumi	Gifu	03.07.2001	2017.03	180 cm 109 kg
357	Jd4e	Ayanofuji	Isegahama	Kagoshima	07.08.2005	2024.01	184 cm 167 kg
358	Jd4w	Got6	Nishonoseki	Mie	11.12.2007	2026.03	175 cm 154 kg
359	Jd5e	Kanry5	Arashio	Tochigi	18.04.1992	2008.03	178 cm 118 kg
360	Jd5w	Amidaishin	Nishonoseki	Ibaraki	24.06.2008	2024.03	175 cm 123 kg
361	Jd6e	Kakizoe	Ikazuchi	Tokyo	18.09.2007	2026.05	180 cm 116 kg
362	Jd6w	Ry5tsukasa	Ikazuchi	Shizuoka	13.02.1997	2015.01	167 cm 141 kg
363	Jd7e	Y6k6maru	Musashigawa	Okayama	27.05.2000	2019.03	178 cm 142 kg
364	Jd7w	Chiyo9ga	Kokonoe	Osaka	19.01.2000	2018.03	173 cm 125 kg
365	Jd8e	9atari	Shikihide	Saitama	27.11.1999	2015.03	176 cm 141 kg
366	Jd8w	Asasubaru	Takasago	Aomori	20.10.2005	2026.01	176 cm 135 kg
367	Jd9e	G6seimaru	Takekuma	Kochi	21.01.2007	2024.11	169 cm 121 kg
368	Jd9w	Fujiy5h6	Fujishima	Nagano	01.08.2000	2019.01	178 cm 125 kg
369	Jd10e	Iinory5	Sakaigawa	Nagasaki	01.12.2005	2025.05	173 cm 108 kg
370	Jd10w	Ishiazuma	Tamanoi	Miyagi	08.11.1998	2014.03	165 cm 134 kg
371	Jd11e	Asahabataki	Takasago	Aichi	21.04.2003	2019.03	178 cm 150 kg
372	Jd11w	Najima	Minato	Kumamoto	18.04.2006	2022.03	179 cm 102 kg
373	Jd12e	Ry5seiyama	Dewanoumi	Tokyo	12.12.1991	2007.03	172 cm 147 kg
374	Jd12w	Asaazuma	Takasago	Kochi	18.05.1999	2018.01	183 cm 128 kg
375	Jd13e	Bu6maru	Musashigawa	Oita	20.09.1998	2015.11	178 cm 204 kg
376	Jd13w	Katsunofuji	Sakaigawa	Aomori	04.05.1984	2003.01	181 cm 144 kg
377	Jd14e	Taranami	Tatsunami	Nagasaki	19.02.2002	2017.03	178 cm 153 kg
378	Jd14w	Tsurugifuji	Takadagawa	Yamanashi	26.10.2008	2024.03	185 cm 119 kg
379	Jd15e	Daikinry5	Sakaigawa	Yamaguchi	17.03.2004	2022.03	172 cm 114 kg
380	Jd15w	Tosashimizu	Tokitsukaze	Kochi	25.02.1997	2015.05	169 cm 191 kg
381	Jd16e	Naniwamusashi	Musashigawa	Osaka	13.02.2004	2019.03	174 cm 93 kg
382	Jd16w	Akinishiki	Asahiyama	Hiroshima	10.10.1999	2018.03	166 cm 81 kg
383	Jd17e	Ikazuchish5	Ikazuchi	Tokyo	03.07.2008	2025.03	173 cm 115 kg
384	Jd17w	Asahanshin	Takasago	Osaka	04.06.2000	2016.03	183 cm 137 kg
385	Jd18e	Harima6	Yamahibiki	Hyogo	08.07.2002	2021.03	173 cm 124 kg
386	Jd18w	Daish6ry5	Yamahibiki	Hyogo	03.11.2002	2021.03	177 cm 113 kg
387	Jd19e	Amane	Shikoroyama	Kanagawa	21.11.1998	2017.03	182 cm 158 kg
388	Jd19w	Masarufuji	Isegahama	Ibaraki	06.11.2007	2023.03	175 cm 96 kg
389	Jd20e	Asarikimaru	Takasago	Osaka	26.03.2002	2025.03	183 cm 123 kg
390	Jd20w	Chiyonoteru	Kokonoe	Oita	13.05.2004	2023.03	177 cm 110 kg
391	Jd21e	Sh5ji	Kise	Nara	24.10.1995	2014.03	176 cm 135 kg
392	Jd21w	Kayatoiwa	Minato	Gunma	13.07.1991	2007.03	177 cm 112 kg
393	Jd22e	Datenoumi	Isenoumi	Miyagi	12.01.2005	2023.03	193 cm 152 kg
394	Jd22w	Kikush6ki	Hidenoyama	Saitama	27.11.2007	2023.03	177 cm 149 kg
395	Jd23e	Hamadayama	Shibatayama	Tokyo	02.12.1991	2007.03	171 cm 124 kg
396	Jd23w	Sekizuka	Tagonoura	Aichi	21.04.1997	2013.03	183 cm 128 kg
397	Jd24e	Asanoj6	Takasago	Kochi	03.09.1986	2004.01	174 cm 117 kg
398	Jd24w	Chiyotaisei	Kokonoe	Kumamoto	13.04.2001	2020.03	179 cm 144 kg
399	Jd25e	Hikarumusashi	Musashigawa	U.S.A.	07.11.2005	2024.11	182 cm 131 kg
400	Jd25w	B6sh5yama	Sakaigawa	Chiba	23.06.2004	2020.03	188 cm 171 kg
401	Jd26e	Kakush6	Otowayama	Nagano	15.08.2006	2025.03	178 cm 117 kg
402	Jd26w	Reonmaru	Shikihide	Chiba	02.08.1999	2016.03	171 cm 196 kg
403	Jd27e	Soedayama	Hidenoyama	Fukuoka	06.08.2007	2026.03	181 cm 133 kg
404	Jd27w	Furanshisu	Shikihide	Philippines	04.08.1998	2016.03	174 cm 114 kg
405	Jd28e	Aoifuji	Isegahama	Kanagawa	28.06.2003	2021.11	166 cm 105 kg
406	Jd28w	Kaze6ka	Oshiogawa	Akita	10.10.2006	2025.03	177 cm 177 kg
407	Jd29e	Daish6ki	Oitekaze	Hyogo	05.05.1997	2013.03	183 cm 149 kg
408	Jd29w	Tochikasuga	Kasugano	Aichi	01.10.1983	1999.03	176 cm 135 kg
409	Jd30e	Kib6h6	Otake	Gifu	02.04.2004	2020.03	171 cm 95 kg
410	Jd30w	Hitachig6	Fujishima	Ibaraki	17.06.1985	2004.01	182 cm 143 kg
411	Jd31e	Tsurunosato	Nishiiwa	Aomori	25.01.2007	2025.03	173 cm 108 kg
412	Jd31w	Tochimitsuru	Kasugano	Tokyo	08.06.1995	2014.03	171 cm 118 kg
413	Jd32e	Hienriki	Oshiogawa	Niigata	06.03.1983	1998.03	178 cm 121 kg
414	Jd32w	Sawayaka	Shikihide	Shizuoka	02.02.2000	2016.05	171 cm 97 kg
415	Jd33e	Oginosh6	Dewanoumi	Osaka	03.06.1993	2009.03	182 cm 120 kg
416	Jd33w	Kaihakush6	Asakayama	Tokyo	20.09.2007	2024.03	178 cm 116 kg
417	Jd34e	Chiyotsurugi	Kokonoe	Chiba	18.06.2003	2019.07	170 cm 103 kg
418	Jd34w	Kuki6	Onoe	Mie	08.03.1996	2014.01	175 cm 146 kg
419	Jd35e	Dewanosora	Dewanoumi	Nagasaki	03.07.1999	2015.03	178 cm 146 kg
420	Jd35w	Wakazakura	Kasugano	Kyoto	04.04.1995	2018.03	181 cm 129 kg
421	Jd36e	Wakahizen	Shibatayama	Nagasaki	22.12.1990	2006.03	169 cm 127 kg
422	Jd36w	S6seizan	Nishonoseki	Tokyo	03.07.2004	2023.03	187 cm 138 kg
423	Jd37e	Tochiaoi	Kasugano	Kanagawa	09.02.2006	2024.03	180 cm 131 kg
424	Jd37w	Sakabayashi	Onoe	Toyama	28.11.1999	2018.01	176 cm 129 kg
425	Jd38e	Ai	Takadagawa	Tokushima	30.01.1999	2018.03	177 cm 108 kg
426	Jd38w	Hokutoshin	Hakkaku	Nagano	10.11.2001	2017.03	172 cm 139 kg
427	Jd39e	Umeyama	Futagoyama	Gunma	14.02.2007	2025.03	177 cm 143 kg
428	Jd39w	Hanenoyama	Hanaregoma	Oita	20.05.2007	2026.03	174 cm 148 kg
429	Jd40e	Tsurunoumi	Shikoroyama	Osaka	07.02.2004	2019.03	174 cm 79 kg
430	Jd40w	F5bu	Musashigawa	Tokyo	28.07.1998	2014.05	178 cm 115 kg
431	Jd41e	Daitenshin	Onomatsu	Fukuoka	19.05.2005	2021.05	171 cm 108 kg
432	Jd41w	Kenshin	Sakaigawa	Niigata	04.04.1996	2015.01	173 cm 127 kg
433	Jd42e	Datenomori	Isenoumi	Miyagi	12.01.2005	2023.03	192 cm 159 kg
434	Jd42w	6jiyama	Tagonoura	Aichi	06.07.2001	2017.03	192 cm 129 kg
435	Jd43e	Sadanokuni	Sakaigawa	Nagasaki	02.04.1988	2004.03	182 cm 108 kg
436	Jd43w	Daibash6	Oitekaze	Gifu	21.03.2008	2023.03	166 cm 81 kg
437	Jd44e	Sat6	Arashio	Miyagi	13.05.2009	2025.07	175 cm 117 kg
438	Jd44w	Kais6	Asakayama	Saitama	17.05.2008	2024.03	175 cm 126 kg
439	Jd45e	Komanofuji	Isegahama	Kanagawa	06.12.2005	2025.03	175 cm 128 kg
440	Jd45w	Sh6ketsu	Shibatayama	Shizuoka	05.09.1976	1995.03	183 cm 164 kg
441	Jd46e	Suigafuji	Isegahama	Ibaraki	14.10.2004	2020.03	170 cm 107 kg
442	Jd46w	Genbumaru	Onoe	Kumamoto	22.07.1995	2014.01	170 cm 147 kg
443	Jd47e	S6ga	Futagoyama	Saitama	09.02.2003	2018.05	180 cm 159 kg
444	Jd47w	Tochihayate	Kasugano	Tokyo	28.10.1991	2010.03	167 cm 176 kg
445	Jd48e	Takatairiku	Minatogawa	Gifu	01.07.2005	2021.03	166 cm 125 kg
446	Jd48w	Fukuazuma	Tamanoi	Fukushima	24.11.1999	2015.05	174 cm 145 kg
447	Jd49e	Musashiumi	Fujishima	Ehime	26.04.1981	1997.03	181 cm 150 kg
448	Jd49w	Daish6heki	Oitekaze	Kagawa	19.07.2004	2023.03	181 cm 148 kg
449	Jd50e	Fukush6ry5	Minato	Tokyo	16.03.2000	2015.03	181 cm 133 kg
450	Jd50w	Daish6	Oitekaze	Ishikawa	04.06.2000	2016.03	171 cm 142 kg
451	Jd51e	Ry5bumaru	Musashigawa	Gifu	11.07.1998	2014.05	183 cm 153 kg
452	Jd51w	Takataish6	Minatogawa	Tokyo	15.06.1995	2011.05	174 cm 135 kg
453	Jd52e	Onbashira	Nishonoseki	Nagano	04.07.2006	2022.03	172 cm 127 kg
454	Jd52w	Azumanami	Tamanoi	Fukushima	29.11.1984	2007.09	173 cm 144 kg
455	Jd53e	Hokutoyoshi	Hakkaku	Hokkaido	16.07.1997	2016.03	179 cm 155 kg
456	Jd53w	Mikinosato	Nishiiwa	Tokyo	20.01.2005	2020.03	181 cm 117 kg
457	Jd54e	Daitengu	Takadagawa	Tokyo	17.06.2004	2023.01	178 cm 107 kg
458	Jd54w	Yamanobe	Dewanoumi	Tokyo	17.02.2010	2025.03	168 cm 77 kg
459	Jd55e	Banju	Isegahama	Nara	18.03.1987	2002.03	178 cm 141 kg
460	Jd55w	Miyafuji	Isegahama	Shizuoka	28.07.2005	2024.05	175 cm 138 kg
461	Jd56e	Ibuki	Musashigawa	Gifu	19.12.2004	2020.07	183 cm 175 kg
462	Jd56w	Tanaka	Nishonoseki	Kumamoto	04.04.2006	2025.05	175 cm 140 kg
463	Jd57e	Chiyoaoi	Kokonoe	Aichi	06.12.2004	2020.07	171 cm 99 kg
464	Jd57w	Shimabukuro	Hanaregoma	Okinawa	19.08.2004	2023.03	175 cm 125 kg
465	Jd58e	Kirinohana	Arashio	Toyama	08.01.2005	2020.03	180 cm 102 kg
466	Jd58w	K6sei	Hidenoyama	Saga	14.08.2008	2024.05	165 cm 67 kg
467	Jd59e	Tamanotora	Kataonami	Osaka	22.12.2005	2021.03	175 cm 112 kg
468	Jd59w	Fujinoteru	Onoe	Tokyo	24.08.1998	2014.03	166 cm 91 kg
469	Jd60e	Sh6taimu	Shikoroyama	Saitama	31.01.2003	2021.07	176 cm 154 kg
470	Jd60w	K6ga	Futagoyama	Mie	12.12.2005	2021.09	177 cm 119 kg
471	Jd61e	Maniwayama	Takadagawa	Okayama	14.06.2003	2019.03	177 cm 124 kg
472	Jd61w	Sanukiry5	Otowayama	Kagawa	08.09.2008	2024.03	172 cm 116 kg
473	Jd62e	Daitensh6	Oitekaze	Aichi	11.01.2006	2021.05	172 cm 122 kg
474	Jd62w	Satomatsunaga	Nishiiwa	Osaka	23.02.2010	2025.03	171 cm 131 kg
475	Jd63e	Kyokush6ri	Oshima	Hyogo	10.03.1995	2013.01	168 cm 187 kg
476	Jd63w	Wakahomura	Shikoroyama	Ishikawa	16.03.2006	2024.03	168 cm 97 kg
477	Jd64e	Ogawa	Tamanoi	Fukuoka	10.05.2007	2026.05	181 cm 148 kg
478	Jd64w	Matsuzawa	Tagonoura	Saitama	14.06.2005	2021.03	169 cm 93 kg
479	Jd65e	Tomimaru	Sakaigawa	Yamaguchi	23.12.2009	2025.05	175 cm 143 kg
480	Jd65w	Terutaka	Onoe	Tokyo	06.03.2001	2018.11	176 cm 137 kg
481	Jd66e	Ibata	Sakaigawa	Saitama	23.11.2007	2026.03	175 cm 133 kg
482	Jd66w	Aratobi	Isenoumi	Iwate	25.07.2006	2022.03	177 cm 99 kg
483	Jd67e	Wakaarata	Nishiiwa	Osaka	16.11.2002	2018.03	166 cm 116 kg
484	Jd67w	Kikuchi	Futagoyama	Kyoto	03.02.2009	2024.05	179 cm 117 kg
485	Jd68e	Minami	Hidenoyama	Okayama	02.06.2006	2025.05	178 cm 111 kg
486	Jd68w	Kyokurenma	Oshima	Kanagawa	26.03.2008	2026.01	175 cm 133 kg
487	Jd69e	Kat6	Nakamura	Akita	03.09.2005	2024.01	181 cm 128 kg
488	Jd69w	Takasu	Tagonoura	Ibaraki	04.05.2004	2020.03	175 cm 154 kg
489	Jd70e	Ideno	Hidenoyama	Tokyo	10.04.2008	2024.11	170 cm 122 kg
490	Jd70w	Kyokug6sei	Oshima	Kanagawa	28.08.2007	2026.01	176 cm 123 kg
491	Jd71e	Yamane	Naruto	Shimane	14.11.2003	2019.05	175 cm 130 kg
492	Jd71w	Tochigidake	Kasugano	Gifu	20.11.1991	2010.03	174 cm 127 kg
493	Jd72e	Watatani	Arashio	Ishikawa	07.07.1999	2015.05	174 cm 93 kg
494	Jd72w	Azuma	Ajigawa	Aomori	12.05.2006	2025.05	168 cm 111 kg
495	Jd73e	Hokutoizumi	Hakkaku	Hiroshima	27.02.1998	2016.03	174 cm 130 kg
496	Jd73w	Tsuyasato	Minato	Saitama	25.05.2001	2017.03	168 cm 159 kg
497	Jd74e	Asasakurai	Takasago	Miyagi	28.11.2007	2023.03	173 cm 141 kg
498	Jd74w	Matsugashima	Takadagawa	Shizuoka	19.09.2002	2018.03	178 cm 120 kg
499	Jd75e	Hagane	Otowayama	Aichi	29.08.1981	2000.03	178 cm 144 kg
500	Jd75w	Sachinoyama	Takadagawa	Okayama	24.04.2007	2023.03	168 cm 84 kg
501	Jd76e	Hokuy6zan	Tatsunami	Hokkaido	26.11.1993	2009.03	179 cm 142 kg
502	Jd76w	Yukiamami	Tatsunami	Kagoshima	09.01.1998	2013.03	185 cm 153 kg
503	Jd77e	Hidano	Arashio	Toyama	14.09.1990	2011.11	178 cm 132 kg
504	Jd77w	Bish6maru	Musashigawa	Shizuoka	08.05.2007	2023.03	180 cm 111 kg
505	Jd78e	Shibuya	Nishonoseki	Ibaraki	02.07.2005	2024.01	184 cm 126 kg
506	Jd78w	Fujinonami	Fujishima	Tokushima	21.12.1999	2018.03	166 cm 109 kg
507	Jd79e	S6noshun	Arashio	Kagoshima	18.11.2002	2021.03	169 cm 98 kg
508	Jd79w	Asatenmai	Takasago	Miyagi	23.05.1981	2000.03	171 cm 110 kg
509	Jd80e	Kakuh6	Otowayama	Kagawa	20.08.2007	2023.03	172 cm 104 kg
510	Jd80w	Mitsurufuji	Isegahama	Osaka	11.05.2009	2025.03	187 cm 114 kg
511	Jd81e	Yoshiazuma	Tamanoi	Kumamoto	26.05.1977	1996.01	195 cm 160 kg
512	Jd81w	Kyokuhayate	Oshima	Kanagawa	25.01.2001	2019.01	170 cm 86 kg
513	Jd82e	Motoazuma	Tamanoi	Nagano	15.12.1991	2008.03	170 cm 113 kg
514	Jd82w	Chiyodaig6	Kokonoe	Hyogo	28.02.1998	2016.07	185 cm 139 kg
515	Jd83e	Futagawa	Nishikido	Tokyo	11.09.2009	2025.03	168 cm 123 kg
516	Jd83w	Dewanowaka	Dewanoumi	Hokkaido	16.10.2003	2022.03	174 cm 78 kg
517	Jd84e	Kido	Tamanoi	Ehime	08.05.2006	2025.03	177 cm 154 kg
518	Jd84w	Asashiy5	Takasago	Mie	08.08.1994	2017.03	184 cm 155 kg
519	Jd85e	Biganzan	Yamahibiki	Okayama	21.06.2002	2018.03	186 cm 197 kg
520	Jd85w	Ikazuchiarata	Ikazuchi	Fukuoka	21.06.2009	2025.03	173 cm 170 kg
521	Jd86e	Hish5yama	Sakaigawa	Kumamoto	08.07.2004	2020.03	169 cm 117 kg
522	Jd86w	T6s6umi	Tamanoi	Iwate	23.03.2010	2025.05	178 cm 113 kg
523	Jd87e	Kokury5nami	Tatsunami	Fukuoka	20.04.1995	2014.03	177 cm 114 kg
524	Jd87w	Toranomaru	Onoe	Kagoshima	06.03.2010	2025.03	166 cm 107 kg
525	Jd88e	Hokutonada	Hanaregoma	Hokkaido	19.01.2007	2025.03	175 cm 126 kg
526	Jd88w	Chiyofuku	Kokonoe	Tochigi	02.09.2004	2020.07	172 cm 154 kg
527	Jd89e	Shinseid6	Yamahibiki	Hyogo	22.06.2003	2021.09	170 cm 96 kg
528	Jd89w	Asakawasumi	Takasago	Tokyo	10.04.2008	2025.01	175 cm 94 kg
529	Jd90e	Hirose	Arashio	Tokushima	18.10.1988	2009.09	176 cm 126 kg
530	Jd90w	Sumiyoshi	Nishonoseki	Aichi	28.12.2009	2025.03	166 cm 101 kg
531	Jd91e	Kaigyokusei	Asakayama	Saitama	06.04.2008	2024.03	178 cm 124 kg
532	Jd91w	Yamauchi	Tagonoura	Chiba	05.02.2010	2025.03	170 cm 119 kg
533	Jd92e	Wakaikki	Hanaregoma	Fukuoka	16.04.1998	2014.03	172 cm 126 kg
534	Jd92w	Seiseig6	Nishonoseki	Fukushima	03.06.2008	2024.03	166 cm 115 kg
535	Jd93e	Tenichi	Yamahibiki	Niigata	22.11.1977	1993.03	170 cm 145 kg
536	Jd93w	Kotoyoshino	Sadogatake	Shizuoka	17.06.2010	2026.03	163 cm 82 kg
537	Jd94e	Chiyok6zan	Kokonoe	Tokyo	23.05.2000	2019.05	175 cm 145 kg
538	Jd94w	G6kishin	Shikihide	Akita	01.06.1992	2017.03	164 cm 152 kg
539	Jd95e	Toki6	Isenoumi	Iwate	16.08.2000	2016.03	176 cm 125 kg
540	Jd95w	Urutora	Shikihide	Tochigi	08.05.1989	2010.09	165 cm 60 kg
541	Jd96e	Kotodaig6	Sadogatake	Oita	14.01.1993	2011.05	187 cm 129 kg
542	Jd96w	Hara	Hakkaku	Shimane	26.04.2007	2024.03	170 cm 116 kg
543	Jd97e	Daishish6	Oitekaze	Ehime	14.01.2009	2024.03	171 cm 105 kg
544	Jd97w	Kumanishiki	Takekuma	Kanagawa	04.03.2004	2024.07	183 cm 137 kg
545	Jd98e	Ry5gi	Tagonoura	Fukuoka	03.12.2009	2025.03	175 cm 139 kg
546	Jd98w	Kototerao	Sadogatake	Fukuoka	14.01.2010	2025.03	175 cm 108 kg
547	Jd99e	Yamada	Nishonoseki	Aomori	02.06.2004	2024.05	173 cm 81 kg
548	Jd99w	Kaze6ki	Oshiogawa	Akita	01.12.2009	2025.03	172 cm 121 kg
549	Jd100e	Wakahasegawa	Nishiiwa	Aomori	13.07.2004	2025.03	172 cm 117 kg
550	Jd100w	Tsurunofuji	Isegahama	Kanagawa	13.03.2007	2025.01	174 cm 150 kg
551	Jk1e	Setonory5	Otowayama	Kagawa	08.07.2010	2026.03	176 cm 114 kg
552	Jk1w	Sadanoj6	Sakaigawa	Chiba	05.01.2005	2020.03	169 cm 136 kg
553	Jk2e	9kuni	Oitekaze	Tokyo	18.09.1992	2010.11	185 cm 122 kg
554	Jk2w	Bakukoshin	Shikihide	Fukushima	09.12.1999	2017.03	169 cm 98 kg
555	Jk3e	Shishimaru	Tagonoura	Tokyo	25.10.2002	2018.03	174 cm 128 kg
556	Jk3w	Chiyooume	Kokonoe	Tokyo	03.01.1986	2004.03	173 cm 99 kg
557	Jk4e	Azumayama	Tamanoi	Fukushima	10.06.1994	2010.05	183 cm 118 kg
558	Jk4w	Kotohiranuma	Sadogatake	Miyazaki	04.11.2010	2026.03	190 cm 118 kg
559	Jk5e	Kyokutaiy6	Oshima	Hokkaido	27.01.2008	2026.01	174 cm 95 kg
560	Jk5w	Kotofuno	Sadogatake	Shimane	07.07.2006	2022.03	174 cm 149 kg
561	Jk6e	Tensei	Tamanoi	Nagano	30.05.2009	2025.03	176 cm 139 kg
562	Jk6w	Kokubo	Asakayama	Aichi	15.05.2010	2026.03	178 cm 174 kg
563	Jk7e	Usagifuji	Isegahama	Chiba	18.08.2009	2025.03	182 cm 123 kg
564	Jk7w	Kotokawabuchi	Sadogatake	Kochi	29.05.2010	2026.03	167 cm 83 kg
565	Jk8e	Chiyoshinzan	Kokonoe	Chiba	15.10.2007	2026.01	183 cm 123 kg
566	Jk8w	Akenoyama	Ajigawa	Mie	14.06.2006	2025.01	180 cm 131 kg
567	Jk9e	Kazenohana	Oshiogawa	Akita	26.07.2006	2025.03	173 cm 71 kg
568	Jk9w	Wakasasaki	Nishiiwa	Aomori	06.01.2009	2024.03	171 cm 121 kg
569	Jk10e	Uza	Onoe	Okinawa	05.09.2002	2026.05	176 cm 175 kg
570	Jk10w	Chiyonotaka	Kokonoe	Oita	20.12.2010	2026.05	169 cm 96 kg
571	Jk11e	9kuniyama	Asahiyama	Tokyo	18.09.1992	2008.03	188 cm 132 kg
572	Jk11w	Kotoishida	Sadogatake	Osaka	24.08.2010	2026.03	171 cm 122 kg
573	Jk12e	Shimano	Arashio	Chiba	15.04.2010	2026.03	180 cm 84 kg
574	Jk12w	Ky6nosato	Isenoumi	Kyoto	26.09.1996	2015.03	184 cm 164 kg
575	Jk13e	Higonory5	Kise	Kumamoto	19.11.1985	2004.03	172 cm 182 kg
576	Jk13w	Itakozakura	Shikihide	Ibaraki	02.10.1978	1994.03	175 cm 113 kg
577	Jk14e	Moriurara	Otake	Chiba	16.06.1987	2003.05	167 cm 136 kg
578	Jk14w	Somanoshin	Hidenoyama	Shiga	04.06.2010	2026.03	166 cm 103 kg
579	Jk15e	Honda	Shikoroyama	Shizuoka	17.11.2010	2026.03	190 cm 139 kg
580	Jk15w	Waka9nehara	Nishiiwa	Tokyo	12.06.2003	2020.03	170 cm 94 kg
581	Jk16e	T6gyokuk6	Tamanoi	Hyogo	29.08.2007	2023.03	172 cm 125 kg
582	Jk16w	Fukufukumaru	Tagonoura	Ehime	25.06.2008	2024.03	173 cm 147 kg
583	Jk17e	Anzakura	Ajigawa	Aomori	26.02.2005	2022.11	175 cm 103 kg
584	Jk17w	J6sh6y5	Minatogawa	Mongolia	13.04.2004	2026.05	177 cm 124 kg
585	Jk18e	Eisei	Minato	Great Britain	23.06.2009	2026.05	187 cm 120 kg
586	Jk18w	Hokuto	Hakkaku	Mongolia	22.11.2006	2026.05	181 cm 150 kg
587	Jk19e	Kuwae	Futagoyama	Kanagawa	20.09.2004	2023.03	172 cm 111 kg
588	Jk19w	Inoue	Kise	Kumamoto	14.11.2007	2026.07	189 cm 165 kg
589	Jk20e	Tengakufuji	Isegahama	Saga	06.09.2003	2026.07	180 cm 134 kg
590	Jk20w	Chiyoshinkai	Kokonoe	Saga	10.06.2008	2026.07	174 cm 90 kg
591	Jk21e	Daik6	Onomatsu	Osaka	01.02.2007	2024.11	174 cm 101 kg
592	Jk21w	Terunosato	Tagonoura	Ehime	17.01.1978	1993.03	172 cm 190 kg
593	Jk22e	Tadokoro	Nishonoseki	Ibaraki	04.01.2009	2026.07	182 cm 143 kg
594	Mz	9noj6	Takadagawa	Fukuoka	31.01.1996	2011.05	183 cm 148 kg
595	Mz	J6k6ki	Musashigawa	Osaka	16.07.2006	2022.03	177 cm 132 kg
596	Mz	Takano	Kise	Kumamoto	17.05.2001	2020.07	177 cm 157 kg
597	Mz	Toramusashi	Musashigawa	Yamanashi	01.03.2005	2020.03	184 cm 143 kg
598	Mz	Sunamusashi	Musashigawa	Tokyo	07.03.2008	2026.09	187 cm 122 kg
599	Mz	Matsunosato	Nishonoseki	Kumamoto	06.05.2007	2026.09	188 cm 165 kg
600	Mz	Hajime	Kise	Kumamoto	02.10.2010	2026.09	176 cm 110 kg
601	Mz	Shinmichi	Takadagawa	Ibaraki	31.12.2010	2026.09	165 cm 57 kg
602	Bg	Haruto	Shikoroyama	Tokyo	02.02.2011	2026.05	178 cm 156 kg
603	Bg	Adachi	Nishonoseki	Kanagawa	15.07.1985	2002.05	182 cm 200 kg
604	Bg	Komanokuni	Shibatayama	Kanagawa	29.06.1990	2006.03	175 cm 208 kg
605	Bg	Kaizen	Asakayama	Kagoshima	29.07.1993	2016.01	175 cm 121 kg
606	Ret	Daish6maru	Oitekaze	Osaka	10.07.1991	2014.03	175 cm 153 kg
607	Ret	Tatsu6sh6	Tatsunami	Okinawa	01.09.2003	2022.03	184 cm 143 kg
608	Ret	Asash6rei	Takasago	Aichi	23.12.2004	2020.03	169 cm 110 kg
609	Ret	Nishiki6	Nishikido	Akita	23.07.2005	2024.01	173 cm 144 kg
610	Ret	Asahirai	Takasago	Osaka	08.06.2009	2025.03	171 cm 101 kg
\.


--
-- Data for Name: romanization; Type: TABLE DATA; Schema: public; Owner: postgres
--

COPY public.romanization (rikishi_id, iteration, base_romanization, naive_hepburn, hepburn, waapuro) FROM stdin;
1	1	9nosato	Onosato	Ōnosato	Oonosato
2	1	H6sh6ry5	Hoshoryu	Hōshōryū	Houshouryuu
3	1	Kirishima	Kirishima	Kirishima	Kirishima
4	1	Kotozakura	Kotozakura	Kotozakura	Kotozakura
5	1	Aonishiki	Aonishiki	Aonishiki	Aonishiki
6	1	Atamifuji	Atamifuji	Atamifuji	Atamifuji
7	1	Fujinokawa	Fujinokawa	Fujinokawa	Fujinokawa
8	1	Hakunofuji	Hakunofuji	Hakunofuji	Hakunofuji
9	1	Daieish6	Daieisho	Daieishō	Daieishou
10	1	Kotosh6h6	Kotoshoho	Kotoshōhō	Kotoshouhou
11	1	Kotoeih6	Kotoeiho	Kotoeihō	Kotoeihou
12	1	Takayasu	Takayasu	Takayasu	Takayasu
13	1	Yoshinofuji	Yoshinofuji	Yoshinofuji	Yoshinofuji
14	1	G6noyama	Gonoyama	Gōnoyama	Gounoyama
15	1	Churanoumi	Churanoumi	Churanoumi	Churanoumi
16	1	Takanosh6	Takanosho	Takanoshō	Takanoshou
17	1	Fujiry6ga	Fujiryoga	Fujiryōga	Fujiryouga
18	1	R6ga	Roga	Rōga	Rouga
19	1	6sh6ma	Oshoma	Ōshōma	Oushouma
20	1	Asanoyama	Asanoyama	Asanoyama	Asanoyama
21	1	Ichiyamamoto	Ichiyamamoto	Ichiyamamoto	Ichiyamamoto
22	1	Fujiseiun	Fujiseiun	Fujiseiun	Fujiseiun
23	1	Nishikifuji	Nishikifuji	Nishikifuji	Nishikifuji
24	1	Takerufuji	Takerufuji	Takerufuji	Takerufuji
25	1	Hiradoumi	Hiradoumi	Hiradoumi	Hiradoumi
26	1	Ura	Ura	Ura	Ura
27	1	Shishi	Shishi	Shishi	Shishi
28	1	6h6	Oho	Ōhō	Ouhou
29	1	Kinb6zan	Kinbozan	Kinbōzan	Kinbouzan
30	1	Wakamotoharu	Wakamotoharu	Wakamotoharu	Wakamotoharu
31	1	Sh6dai	Shodai	Shōdai	Shoudai
32	1	Wakatakakage	Wakatakakage	Wakatakakage	Wakatakakage
33	1	Asahakury5	Asahakuryu	Asahakuryū	Asahakuryuu
34	1	Asak6ry5	Asakoryu	Asakōryū	Asakouryuu
35	1	Abi	Abi	Abi	Abi
36	1	Tobizaru	Tobizaru	Tobizaru	Tobizaru
37	1	Chiyosh6ma	Chiyoshoma	Chiyoshōma	Chiyoshouma
38	1	Asasuiry5	Asasuiryu	Asasuiryū	Asasuiryuu
39	1	Tokihayate	Tokihayate	Tokihayate	Tokihayate
40	1	Wakanosh6	Wakanosho	Wakanoshō	Wakanoshou
41	1	Toshinofuji	Toshinofuji	Toshinofuji	Toshinofuji
42	1	Sh6nannoumi	Shonannoumi	Shōnannoumi	Shounannoumi
43	1	Dewanory5	Dewanoryu	Dewanoryū	Dewanoryuu
44	1	Kyokukaiy5	Kyokukaiyu	Kyokukaiyū	Kyokukaiyuu
45	1	Daiseizan	Daiseizan	Daiseizan	Daiseizan
46	1	Kazuma	Kazuma	Kazuma	Kazuma
47	1	Tamawashi	Tamawashi	Tamawashi	Tamawashi
48	1	6nokatsu	Onokatsu	Ōnokatsu	Ounokatsu
49	1	Kazeken6	Kazekeno	Kazekenō	Kazekenou
50	1	Mitakeumi	Mitakeumi	Mitakeumi	Mitakeumi
51	1	Sadanoumi	Sadanoumi	Sadanoumi	Sadanoumi
52	1	Arashifuji	Arashifuji	Arashifuji	Arashifuji
53	1	Kitanowaka	Kitanowaka	Kitanowaka	Kitanowaka
54	1	Shirokuma	Shirokuma	Shirokuma	Shirokuma
55	1	Midorifuji	Midorifuji	Midorifuji	Midorifuji
56	1	Tomokaze	Tomokaze	Tomokaze	Tomokaze
57	1	Ry5den	Ryuden	Ryūden	Ryuuden
58	1	Hatsuyama	Hatsuyama	Hatsuyama	Hatsuyama
59	1	Enh6	Enho	Enhō	Enhou
60	1	T6hakury5	Tohakuryu	Tōhakuryū	Touhakuryuu
61	1	Nabatame	Nabatame	Nabatame	Nabatame
62	1	Tanji	Tanji	Tanji	Tanji
63	1	Kagayaki	Kagayaki	Kagayaki	Kagayaki
64	1	Hitoshi	Hitoshi	Hitoshi	Hitoshi
65	1	Tamash6h6	Tamashoho	Tamashōhō	Tamashouhou
66	1	Kay6	Kayo	Kayō	Kayou
67	1	Meisei	Meisei	Meisei	Meisei
68	1	Tokifud6	Tokifudo	Tokifudō	Tokifudou
69	1	Tochitaikai	Tochitaikai	Tochitaikai	Tochitaikai
70	1	Nishikigi	Nishikigi	Nishikigi	Nishikigi
71	1	Nishinory5	Nishinoryu	Nishinoryū	Nishinoryuu
72	1	Asahifuji	Asahifuji	Asahifuji	Asahifuji
73	1	6sh6umi	Oshoumi	Ōshōumi	Oushouumi
74	1	Himukamaru	Himukamaru	Himukamaru	Himukamaru
75	1	Daikish6	Daikisho	Daikishō	Daikishou
76	1	Tochik6dai	Tochikodai	Tochikōdai	Tochikoudai
77	1	Ry5h6	Ryuho	Ryūhō	Ryuuhou
78	1	Ikarigata	Ikarigata	Ikarigata	Ikarigata
79	1	Fujis6dai	Fujisodai	Fujisōdai	Fujisoudai
80	1	9kary5	Okaryu	Ōkaryū	Ookaryuu
81	1	Fujitensei	Fujitensei	Fujitensei	Fujitensei
82	1	Mud6h6	Mudoho	Mudōhō	Mudouhou
83	1	K6tokuzan	Kotokuzan	Kōtokuzan	Koutokuzan
84	1	G6jiny5	Gojinyu	Gōjinyū	Goujinyuu
85	1	Tensh6yama	Tenshoyama	Tenshōyama	Tenshouyama
86	1	Daiy5sh6	Daiyusho	Daiyūshō	Daiyuushou
87	1	Fud6h6	Fudoho	Fudōhō	Fudouhou
88	1	Kamito	Kamito	Kamito	Kamito
89	1	Hokutenkai	Hokutenkai	Hokutenkai	Hokutenkai
90	1	Hakuy6zan	Hakuyozan	Hakuyōzan	Hakuyouzan
91	1	Tsushimanada	Tsushimanada	Tsushimanada	Tsushimanada
92	1	T6shunry5	Toshunryu	Tōshunryū	Toushunryuu
93	1	Nobehara	Nobehara	Nobehara	Nobehara
94	1	Kyokumizuno	Kyokumizuno	Kyokumizuno	Kyokumizuno
95	1	Wakamiyabi	Wakamiyabi	Wakamiyabi	Wakamiyabi
96	1	Sazanami	Sazanami	Sazanami	Sazanami
97	1	Akua	Akua	Akua	Akua
98	1	Osanai	Osanai	Osanai	Osanai
99	1	Kitadaichi	Kitadaichi	Kitadaichi	Kitadaichi
100	1	Mita	Mita	Mita	Mita
101	1	Anhibiki	Anhibiki	Anhibiki	Anhibiki
102	1	9tsuji	Otsuji	Ōtsuji	Ootsuji
103	1	Tochimusashi	Tochimusashi	Tochimusashi	Tochimusashi
104	1	Gy6toku	Gyotoku	Gyōtoku	Gyoutoku
105	1	9mori	Omori	Ōmori	Oomori
106	1	Tokunomusashi	Tokunomusashi	Tokunomusashi	Tokunomusashi
107	1	K6seiry5	Koseiryu	Kōseiryū	Kouseiryuu
108	1	Shimanoumi	Shimanoumi	Shimanoumi	Shimanoumi
109	1	Takakento	Takakento	Takakento	Takakento
110	1	G6noumi	Gonoumi	Gōnoumi	Gounoumi
111	1	Tochiseiry5	Tochiseiryu	Tochiseiryū	Tochiseiryuu
112	1	Daik6sh6	Daikosho	Daikōshō	Daikoushou
113	1	Nihonyanagi	Nihonyanagi	Nihonyanagi	Nihonyanagi
114	1	Mineyaiba	Mineyaiba	Mineyaiba	Mineyaiba
115	1	Ryush6	Ryusho	Ryushō	Ryushou
116	1	Kaiseij6	Kaiseijo	Kaiseijō	Kaiseijou
117	1	Hananoumi	Hananoumi	Hananoumi	Hananoumi
118	1	Obara	Obara	Obara	Obara
119	1	Hanahibiki	Hanahibiki	Hanahibiki	Hanahibiki
120	1	Inami	Inami	Inami	Inami
121	1	Kazenoumi	Kazenoumi	Kazenoumi	Kazenoumi
122	1	Uzumasa	Uzumasa	Uzumasa	Uzumasa
123	1	Kaki	Kaki	Kaki	Kaki
124	1	Kaig6	Kaigo	Kaigō	Kaigou
125	1	G6seizan	Goseizan	Gōseizan	Gouseizan
126	1	Kurohimeyama	Kurohimeyama	Kurohimeyama	Kurohimeyama
127	1	Awanokuni	Awanokuni	Awanokuni	Awanokuni
128	1	Kaish6	Kaisho	Kaishō	Kaishou
129	1	Mienofuji	Mienofuji	Mienofuji	Mienofuji
130	1	Kaishin	Kaishin	Kaishin	Kaishin
131	1	Kakueizan	Kakueizan	Kakueizan	Kakueizan
132	1	Gyoku6zan	Gyokuozan	Gyokuōzan	Gyokuouzan
133	1	Tatsubayama	Tatsubayama	Tatsubayama	Tatsubayama
134	1	Mikazuchiyama	Mikazuchiyama	Mikazuchiyama	Mikazuchiyama
135	1	Hananofuji	Hananofuji	Hananofuji	Hananofuji
136	1	Shimazuumi	Shimazuumi	Shimazuumi	Shimazuumi
137	1	9hata	Ohata	Ōhata	Oohata
138	1	Dewataikai	Dewataikai	Dewataikai	Dewataikai
139	1	Daimasakari	Daimasakari	Daimasakari	Daimasakari
140	1	Tochimaru	Tochimaru	Tochimaru	Tochimaru
141	1	An9sh6	Anosho	Anōshō	Anooshou
142	1	Satorufuji	Satorufuji	Satorufuji	Satorufuji
143	1	Haruyama	Haruyama	Haruyama	Haruyama
144	1	H6gash6	Hogasho	Hōgashō	Hougashou
145	1	6sh6ry5	Oshoryu	Ōshōryū	Oushouryuu
146	1	Yonezawary5	Yonezawaryu	Yonezawaryū	Yonezawaryuu
147	1	6yamada	Oyamada	Ōyamada	Ouyamada
148	1	Nishiomoto	Nishiomoto	Nishiomoto	Nishiomoto
149	1	Yabugasaki	Yabugasaki	Yabugasaki	Yabugasaki
150	1	T6seiry5	Toseiryu	Tōseiryū	Touseiryuu
151	1	Tsurubayashi	Tsurubayashi	Tsurubayashi	Tsurubayashi
152	1	Asanory5	Asanoryu	Asanoryū	Asanoryuu
153	1	Higonomaru	Higonomaru	Higonomaru	Higonomaru
154	1	Aratakayama	Aratakayama	Aratakayama	Aratakayama
155	1	Asonoyama	Asonoyama	Asonoyama	Asonoyama
156	1	Asagyokusei	Asagyokusei	Asagyokusei	Asagyokusei
157	1	Tend6zan	Tendozan	Tendōzan	Tendouzan
158	1	Shiroma	Shiroma	Shiroma	Shiroma
159	1	Tokitenran	Tokitenran	Tokitenran	Tokitenran
160	1	Honoikazuchi	Honoikazuchi	Honoikazuchi	Honoikazuchi
161	1	Tenr6sei	Tenrosei	Tenrōsei	Tenrousei
162	1	Kitaharima	Kitaharima	Kitaharima	Kitaharima
163	1	Kotetsu	Kotetsu	Kotetsu	Kotetsu
164	1	Sh6h6ry5	Shohoryu	Shōhōryū	Shouhouryuu
165	1	Kaida	Kaida	Kaida	Kaida
166	1	Hamayutaka	Hamayutaka	Hamayutaka	Hamayutaka
167	1	Kirinry5	Kirinryu	Kirinryū	Kirinryuu
168	1	Wakanofuji	Wakanofuji	Wakanofuji	Wakanofuji
169	1	Takahara	Takahara	Takahara	Takahara
170	1	Ry5ji	Ryuji	Ryūji	Ryuuji
171	1	Higonoumi	Higonoumi	Higonoumi	Higonoumi
172	1	Shimizuumi	Shimizuumi	Shimizuumi	Shimizuumi
173	1	Ienoshima	Ienoshima	Ienoshima	Ienoshima
174	1	Okada	Okada	Okada	Okada
175	1	Yumenofuji	Yumenofuji	Yumenofuji	Yumenofuji
176	1	Kazemitsuki	Kazemitsuki	Kazemitsuki	Kazemitsuki
177	1	Kototaik6	Kototaiko	Kototaikō	Kototaikou
178	1	Kiyonoumi	Kiyonoumi	Kiyonoumi	Kiyonoumi
179	1	Kiyota	Kiyota	Kiyota	Kiyota
180	1	9yamatoumi	Oyamatoumi	Ōyamatoumi	Ooyamatoumi
181	1	Ikazuchid6	Ikazuchido	Ikazuchidō	Ikazuchidou
182	1	Ieshima	Ieshima	Ieshima	Ieshima
183	1	Imamura	Imamura	Imamura	Imamura
184	1	Tochinobori	Tochinobori	Tochinobori	Tochinobori
185	1	Rinko	Rinko	Rinko	Rinko
186	1	Nionoumi	Nionoumi	Nionoumi	Nionoumi
187	1	Sadanohikari	Sadanohikari	Sadanohikari	Sadanohikari
188	1	Denuma	Denuma	Denuma	Denuma
189	1	Kototsubasa	Kototsubasa	Kototsubasa	Kototsubasa
190	1	Chiyotora	Chiyotora	Chiyotora	Chiyotora
191	1	Kanp5zan	Kanpuzan	Kanpūzan	Kanpuuzan
192	1	Seigo	Seigo	Seigo	Seigo
193	1	Marush6	Marusho	Marushō	Marushou
194	1	Sh6sei	Shosei	Shōsei	Shousei
195	1	Hakugetsur6	Hakugetsuro	Hakugetsurō	Hakugetsurou
196	1	Okinohama	Okinohama	Okinohama	Okinohama
197	1	G6nosh6	Gonosho	Gōnoshō	Gounoshou
198	1	Araoyama	Araoyama	Araoyama	Araoyama
199	1	Asak6ki	Asakoki	Asakōki	Asakouki
200	1	Kassh6	Kassho	Kasshō	Kasshou
201	1	G6nowaka	Gonowaka	Gōnowaka	Gounowaka
202	1	Kyokutend6	Kyokutendo	Kyokutendō	Kyokutendou
203	1	Kiyonohana	Kiyonohana	Kiyonohana	Kiyonohana
204	1	Zuitenry5	Zuitenryu	Zuitenryū	Zuitenryuu
205	1	Hinatary5	Hinataryu	Hinataryū	Hinataryuu
206	1	Kazeeidai	Kazeeidai	Kazeeidai	Kazeeidai
207	1	Kawamura	Kawamura	Kawamura	Kawamura
208	1	Rakanji	Rakanji	Rakanji	Rakanji
209	1	Ag6ra	Agora	Agōra	Agoura
210	1	Kotodaishin	Kotodaishin	Kotodaishin	Kotodaishin
211	1	Oginohama	Oginohama	Oginohama	Oginohama
212	1	Izumifuji	Izumifuji	Izumifuji	Izumifuji
213	1	Yamat6	Yamato	Yamatō	Yamatou
214	1	Hodaka	Hodaka	Hodaka	Hodaka
215	1	Miyanokaze	Miyanokaze	Miyanokaze	Miyanokaze
216	1	Kiry5k6	Kiryuko	Kiryūkō	Kiryuukou
217	1	S6ma	Soma	Sōma	Souma
218	1	Tensh6ma	Tenshoma	Tenshōma	Tenshouma
219	1	Wakaikazuchi	Wakaikazuchi	Wakaikazuchi	Wakaikazuchi
220	1	Chiyoraizan	Chiyoraizan	Chiyoraizan	Chiyoraizan
221	1	T6sh6yama	Toshoyama	Tōshōyama	Toushouyama
222	1	Akiyoshi	Akiyoshi	Akiyoshi	Akiyoshi
223	1	Suyama	Suyama	Suyama	Suyama
224	1	Aron	Aron	Aron	Aron
225	1	Kisenoumi	Kisenoumi	Kisenoumi	Kisenoumi
226	1	Sh6ry5	Shoryu	Shōryū	Shouryuu
227	1	Dairinzan	Dairinzan	Dairinzan	Dairinzan
228	1	Seiy5	Seiyu	Seiyū	Seiyuu
229	1	Kyoda	Kyoda	Kyoda	Kyoda
230	1	Chiyotaih6	Chiyotaiho	Chiyotaihō	Chiyotaihou
231	1	Daihish6	Daihisho	Daihishō	Daihishou
232	1	G66sh6	Goosho	Gōōshō	Gououshou
233	1	Hamanoumi	Hamanoumi	Hamanoumi	Hamanoumi
234	1	Yago	Yago	Yago	Yago
235	1	Akitoba	Akitoba	Akitoba	Akitoba
236	1	Haku6nada	Hakuonada	Hakuōnada	Hakuounada
237	1	Sh6ji	Shoji	Shōji	Shouji
238	1	Bush6zan	Bushozan	Bushōzan	Bushouzan
239	1	Tosamidori	Tosamidori	Tosamidori	Tosamidori
240	1	H6sh5zan	Hoshuzan	Hōshūzan	Houshuuzan
241	1	Furuta	Furuta	Furuta	Furuta
242	1	T6kazan	Tokazan	Tōkazan	Toukazan
243	1	Daishinkai	Daishinkai	Daishinkai	Daishinkai
244	1	Tokikenry5	Tokikenryu	Tokikenryū	Tokikenryuu
245	1	Akinoyama	Akinoyama	Akinoyama	Akinoyama
246	1	Shironoryu	Shironoryu	Shironoryu	Shironoryu
247	1	Yoshiyasu	Yoshiyasu	Yoshiyasu	Yoshiyasu
248	1	Fujinoshin	Fujinoshin	Fujinoshin	Fujinoshin
249	1	Kaishinmaru	Kaishinmaru	Kaishinmaru	Kaishinmaru
250	1	Musubiyama	Musubiyama	Musubiyama	Musubiyama
251	1	Fujiazuma	Fujiazuma	Fujiazuma	Fujiazuma
252	1	Awanoumi	Awanoumi	Awanoumi	Awanoumi
253	1	Sekish6ry5	Sekishoryu	Sekishōryū	Sekishouryuu
254	1	Kazuto	Kazuto	Kazuto	Kazuto
255	1	Shunrai	Shunrai	Shunrai	Shunrai
256	1	Daigoyama	Daigoyama	Daigoyama	Daigoyama
257	1	Harunishiki	Harunishiki	Harunishiki	Harunishiki
258	1	Suzunofuji	Suzunofuji	Suzunofuji	Suzunofuji
259	1	Teraosh6	Teraosho	Teraoshō	Teraoshou
260	1	Chiyono6	Chiyonoo	Chiyonoō	Chiyonoou
261	1	Chiyoyamato	Chiyoyamato	Chiyoyamato	Chiyoyamato
262	1	Yurikish6	Yurikisho	Yurikishō	Yurikishou
263	1	Nishikikuni	Nishikikuni	Nishikikuni	Nishikikuni
264	1	Kobayashi	Kobayashi	Kobayashi	Kobayashi
265	1	Kotakiyama	Kotakiyama	Kotakiyama	Kotakiyama
266	1	Ama6	Amao	Amaō	Amaou
267	1	Taniguchi	Taniguchi	Taniguchi	Taniguchi
268	1	Sachinofuji	Sachinofuji	Sachinofuji	Sachinofuji
269	1	Ikazuchihayate	Ikazuchihayate	Ikazuchihayate	Ikazuchihayate
270	1	6ka	Oka	Ōka	Ouka
271	1	Kuranofuji	Kuranofuji	Kuranofuji	Kuranofuji
272	1	6sh6zan	Oshozan	Ōshōzan	Oushouzan
273	1	Takash6ki	Takashoki	Takashōki	Takashouki
274	1	Kyokutairy5	Kyokutairyu	Kyokutairyū	Kyokutairyuu
275	1	Chiyonokatsu	Chiyonokatsu	Chiyonokatsu	Chiyonokatsu
276	1	Tsukioka	Tsukioka	Tsukioka	Tsukioka
277	1	Asakiry5	Asakiryu	Asakiryū	Asakiryuu
278	1	Ebisumaru	Ebisumaru	Ebisumaru	Ebisumaru
279	1	Churafuji	Churafuji	Churafuji	Churafuji
280	1	Kiyonoyama	Kiyonoyama	Kiyonoyama	Kiyonoyama
281	1	Kojikara	Kojikara	Kojikara	Kojikara
282	1	Asazenshin	Asazenshin	Asazenshin	Asazenshin
283	1	G6hakuun	Gohakuun	Gōhakuun	Gouhakuun
284	1	Kazey5ki	Kazeyuki	Kazeyūki	Kazeyuuki
285	1	Sawada	Sawada	Sawada	Sawada
286	1	Kawazoe	Kawazoe	Kawazoe	Kawazoe
287	1	Wakaterumoto	Wakaterumoto	Wakaterumoto	Wakaterumoto
288	1	Kitanosh6	Kitanosho	Kitanoshō	Kitanoshou
289	1	Sunasaka	Sunasaka	Sunasaka	Sunasaka
290	1	Takanory5	Takanoryu	Takanoryū	Takanoryuu
291	1	Fujis6	Fujiso	Fujisō	Fujisou
292	1	Naya	Naya	Naya	Naya
293	1	Wakenokaze	Wakenokaze	Wakenokaze	Wakenokaze
294	1	Shunta	Shunta	Shunta	Shunta
295	1	Tenei	Tenei	Tenei	Tenei
296	1	Sekimoto	Sekimoto	Sekimoto	Sekimoto
297	1	Nakazawa	Nakazawa	Nakazawa	Nakazawa
298	1	Tokinohira	Tokinohira	Tokinohira	Tokinohira
299	1	Daishimatsu	Daishimatsu	Daishimatsu	Daishimatsu
300	1	Kaihiry5	Kaihiryu	Kaihiryū	Kaihiryuu
301	1	Minorufuji	Minorufuji	Minorufuji	Minorufuji
302	1	Fujimusashi	Fujimusashi	Fujimusashi	Fujimusashi
303	1	9tsuna	Otsuna	Ōtsuna	Ootsuna
304	1	Uchima	Uchima	Uchima	Uchima
305	1	Hokutosakae	Hokutosakae	Hokutosakae	Hokutosakae
306	1	Shinyashiki	Shinyashiki	Shinyashiki	Shinyashiki
307	1	Tokiry5	Tokiryu	Tokiryū	Tokiryuu
308	1	Fukutsuumi	Fukutsuumi	Fukutsuumi	Fukutsuumi
309	1	Asas6rai	Asasorai	Asasōrai	Asasourai
310	1	Takaarashi	Takaarashi	Takaarashi	Takaarashi
311	1	Tsugunohana	Tsugunohana	Tsugunohana	Tsugunohana
312	1	Sh6ran	Shoran	Shōran	Shouran
313	1	Tsugaruumi	Tsugaruumi	Tsugaruumi	Tsugaruumi
314	1	Chiyotaiy6	Chiyotaiyo	Chiyotaiyō	Chiyotaiyou
315	1	Inaba	Inaba	Inaba	Inaba
316	1	Hatooka	Hatooka	Hatooka	Hatooka
317	1	Yutakash6	Yutakasho	Yutakashō	Yutakashou
318	1	Kototaih6	Kototaiho	Kototaihō	Kototaihou
319	1	Tomiyutaka	Tomiyutaka	Tomiyutaka	Tomiyutaka
320	1	Dairaid6	Dairaido	Dairaidō	Dairaidou
321	1	Mihamaumi	Mihamaumi	Mihamaumi	Mihamaumi
322	1	Hakuda	Hakuda	Hakuda	Hakuda
323	1	Haku6maru	Hakuomaru	Hakuōmaru	Hakuoumaru
324	1	Dewanoj6	Dewanojo	Dewanojō	Dewanojou
325	1	Kototaiga	Kototaiga	Kototaiga	Kototaiga
326	1	Satsumash6	Satsumasho	Satsumashō	Satsumashou
327	1	Ikazuchiarashi	Ikazuchiarashi	Ikazuchiarashi	Ikazuchiarashi
328	1	Kumanory5	Kumanoryu	Kumanoryū	Kumanoryuu
329	1	Amakaze	Amakaze	Amakaze	Amakaze
330	1	Fujinowaka	Fujinowaka	Fujinowaka	Fujinowaka
331	1	Hokutory5	Hokutoryu	Hokutoryū	Hokutoryuu
332	1	K6ki	Koki	Kōki	Kouki
333	1	Keiga	Keiga	Keiga	Keiga
334	1	Karino	Karino	Karino	Karino
335	1	Seid6	Seido	Seidō	Seidou
336	1	Masakifuji	Masakifuji	Masakifuji	Masakifuji
337	1	Nojima	Nojima	Nojima	Nojima
338	1	G6seiry5	Goseiryu	Gōseiryū	Gouseiryuu
339	1	Kikunoshiro	Kikunoshiro	Kikunoshiro	Kikunoshiro
340	1	Tsukubayama	Tsukubayama	Tsukubayama	Tsukubayama
341	1	Kazek6dai	Kazekodai	Kazekōdai	Kazekoudai
342	1	Ry5sei	Ryusei	Ryūsei	Ryuusei
343	1	Kaiy5ma	Kaiyuma	Kaiyūma	Kaiyuuma
344	1	Asashinj6	Asashinjo	Asashinjō	Asashinjou
345	1	Ry5ma	Ryuma	Ryūma	Ryuuma
346	1	Hokutosh5	Hokutoshu	Hokutoshū	Hokutoshuu
347	1	D6g6	Dogo	Dōgō	Dougou
348	1	Kyokutaiga	Kyokutaiga	Kyokutaiga	Kyokutaiga
349	1	Daigozakura	Daigozakura	Daigozakura	Daigozakura
350	1	Shimanishiki	Shimanishiki	Shimanishiki	Shimanishiki
351	1	Akatora	Akatora	Akatora	Akatora
352	1	Anry5kai	Anryukai	Anryūkai	Anryuukai
353	1	Matsugi	Matsugi	Matsugi	Matsugi
354	1	Tenry5yama	Tenryuyama	Tenryūyama	Tenryuuyama
355	1	Hakury5	Hakuryu	Hakuryū	Hakuryuu
356	1	Sui6	Suio	Suiō	Suiou
357	1	Ayanofuji	Ayanofuji	Ayanofuji	Ayanofuji
358	1	Got6	Goto	Gotō	Gotou
359	1	Kanry5	Kanryu	Kanryū	Kanryuu
360	1	Amidaishin	Amidaishin	Amidaishin	Amidaishin
361	1	Kakizoe	Kakizoe	Kakizoe	Kakizoe
362	1	Ry5tsukasa	Ryutsukasa	Ryūtsukasa	Ryuutsukasa
363	1	Y6k6maru	Yokomaru	Yōkōmaru	Youkoumaru
364	1	Chiyo9ga	Chiyooga	Chiyoōga	Chiyoooga
365	1	9atari	Oatari	Ōatari	Ooatari
366	1	Asasubaru	Asasubaru	Asasubaru	Asasubaru
367	1	G6seimaru	Goseimaru	Gōseimaru	Gouseimaru
368	1	Fujiy5h6	Fujiyuho	Fujiyūhō	Fujiyuuhou
369	1	Iinory5	Iinoryu	Iinoryū	Iinoryuu
370	1	Ishiazuma	Ishiazuma	Ishiazuma	Ishiazuma
371	1	Asahabataki	Asahabataki	Asahabataki	Asahabataki
372	1	Najima	Najima	Najima	Najima
373	1	Ry5seiyama	Ryuseiyama	Ryūseiyama	Ryuuseiyama
374	1	Asaazuma	Asaazuma	Asaazuma	Asaazuma
375	1	Bu6maru	Buomaru	Buōmaru	Buoumaru
376	1	Katsunofuji	Katsunofuji	Katsunofuji	Katsunofuji
377	1	Taranami	Taranami	Taranami	Taranami
378	1	Tsurugifuji	Tsurugifuji	Tsurugifuji	Tsurugifuji
379	1	Daikinry5	Daikinryu	Daikinryū	Daikinryuu
380	1	Tosashimizu	Tosashimizu	Tosashimizu	Tosashimizu
381	1	Naniwamusashi	Naniwamusashi	Naniwamusashi	Naniwamusashi
382	1	Akinishiki	Akinishiki	Akinishiki	Akinishiki
383	1	Ikazuchish5	Ikazuchishu	Ikazuchishū	Ikazuchishuu
384	1	Asahanshin	Asahanshin	Asahanshin	Asahanshin
385	1	Harima6	Harimao	Harimaō	Harimaou
386	1	Daish6ry5	Daishoryu	Daishōryū	Daishouryuu
387	1	Amane	Amane	Amane	Amane
388	1	Masarufuji	Masarufuji	Masarufuji	Masarufuji
389	1	Asarikimaru	Asarikimaru	Asarikimaru	Asarikimaru
390	1	Chiyonoteru	Chiyonoteru	Chiyonoteru	Chiyonoteru
391	1	Sh5ji	Shuji	Shūji	Shuuji
392	1	Kayatoiwa	Kayatoiwa	Kayatoiwa	Kayatoiwa
393	1	Datenoumi	Datenoumi	Datenoumi	Datenoumi
394	1	Kikush6ki	Kikushoki	Kikushōki	Kikushouki
395	1	Hamadayama	Hamadayama	Hamadayama	Hamadayama
396	1	Sekizuka	Sekizuka	Sekizuka	Sekizuka
397	1	Asanoj6	Asanojo	Asanojō	Asanojou
398	1	Chiyotaisei	Chiyotaisei	Chiyotaisei	Chiyotaisei
399	1	Hikarumusashi	Hikarumusashi	Hikarumusashi	Hikarumusashi
400	1	B6sh5yama	Boshuyama	Bōshūyama	Boushuuyama
401	1	Kakush6	Kakusho	Kakushō	Kakushou
402	1	Reonmaru	Reonmaru	Reonmaru	Reonmaru
403	1	Soedayama	Soedayama	Soedayama	Soedayama
404	1	Furanshisu	Furanshisu	Furanshisu	Furanshisu
405	1	Aoifuji	Aoifuji	Aoifuji	Aoifuji
406	1	Kaze6ka	Kazeoka	Kazeōka	Kazeouka
407	1	Daish6ki	Daishoki	Daishōki	Daishouki
408	1	Tochikasuga	Tochikasuga	Tochikasuga	Tochikasuga
409	1	Kib6h6	Kiboho	Kibōhō	Kibouhou
410	1	Hitachig6	Hitachigo	Hitachigō	Hitachigou
411	1	Tsurunosato	Tsurunosato	Tsurunosato	Tsurunosato
412	1	Tochimitsuru	Tochimitsuru	Tochimitsuru	Tochimitsuru
413	1	Hienriki	Hienriki	Hienriki	Hienriki
414	1	Sawayaka	Sawayaka	Sawayaka	Sawayaka
415	1	Oginosh6	Oginosho	Oginoshō	Oginoshou
416	1	Kaihakush6	Kaihakusho	Kaihakushō	Kaihakushou
417	1	Chiyotsurugi	Chiyotsurugi	Chiyotsurugi	Chiyotsurugi
418	1	Kuki6	Kukio	Kukiō	Kukiou
419	1	Dewanosora	Dewanosora	Dewanosora	Dewanosora
420	1	Wakazakura	Wakazakura	Wakazakura	Wakazakura
421	1	Wakahizen	Wakahizen	Wakahizen	Wakahizen
422	1	S6seizan	Soseizan	Sōseizan	Souseizan
423	1	Tochiaoi	Tochiaoi	Tochiaoi	Tochiaoi
424	1	Sakabayashi	Sakabayashi	Sakabayashi	Sakabayashi
425	1	Ai	Ai	Ai	Ai
426	1	Hokutoshin	Hokutoshin	Hokutoshin	Hokutoshin
427	1	Umeyama	Umeyama	Umeyama	Umeyama
428	1	Hanenoyama	Hanenoyama	Hanenoyama	Hanenoyama
429	1	Tsurunoumi	Tsurunoumi	Tsurunoumi	Tsurunoumi
430	1	F5bu	Fubu	Fūbu	Fuubu
431	1	Daitenshin	Daitenshin	Daitenshin	Daitenshin
432	1	Kenshin	Kenshin	Kenshin	Kenshin
433	1	Datenomori	Datenomori	Datenomori	Datenomori
434	1	6jiyama	Ojiyama	Ōjiyama	Oujiyama
435	1	Sadanokuni	Sadanokuni	Sadanokuni	Sadanokuni
436	1	Daibash6	Daibasho	Daibashō	Daibashou
437	1	Sat6	Sato	Satō	Satou
438	1	Kais6	Kaiso	Kaisō	Kaisou
439	1	Komanofuji	Komanofuji	Komanofuji	Komanofuji
440	1	Sh6ketsu	Shoketsu	Shōketsu	Shouketsu
441	1	Suigafuji	Suigafuji	Suigafuji	Suigafuji
442	1	Genbumaru	Genbumaru	Genbumaru	Genbumaru
443	1	S6ga	Soga	Sōga	Souga
444	1	Tochihayate	Tochihayate	Tochihayate	Tochihayate
445	1	Takatairiku	Takatairiku	Takatairiku	Takatairiku
446	1	Fukuazuma	Fukuazuma	Fukuazuma	Fukuazuma
447	1	Musashiumi	Musashiumi	Musashiumi	Musashiumi
448	1	Daish6heki	Daishoheki	Daishōheki	Daishouheki
449	1	Fukush6ry5	Fukushoryu	Fukushōryū	Fukushouryuu
450	1	Daish6	Daisho	Daishō	Daishou
451	1	Ry5bumaru	Ryubumaru	Ryūbumaru	Ryuubumaru
452	1	Takataish6	Takataisho	Takataishō	Takataishou
453	1	Onbashira	Onbashira	Onbashira	Onbashira
454	1	Azumanami	Azumanami	Azumanami	Azumanami
455	1	Hokutoyoshi	Hokutoyoshi	Hokutoyoshi	Hokutoyoshi
456	1	Mikinosato	Mikinosato	Mikinosato	Mikinosato
457	1	Daitengu	Daitengu	Daitengu	Daitengu
458	1	Yamanobe	Yamanobe	Yamanobe	Yamanobe
459	1	Mimurodake	Mimurodake	Mimurodake	Mimurodake
459	2	Banju	Banju	Banju	Banju
460	1	Miyafuji	Miyafuji	Miyafuji	Miyafuji
461	1	Ibuki	Ibuki	Ibuki	Ibuki
462	1	Tanaka	Tanaka	Tanaka	Tanaka
463	1	Chiyoaoi	Chiyoaoi	Chiyoaoi	Chiyoaoi
464	1	Shimabukuro	Shimabukuro	Shimabukuro	Shimabukuro
465	1	Kirinohana	Kirinohana	Kirinohana	Kirinohana
466	1	K6sei	Kosei	Kōsei	Kousei
467	1	Tamanotora	Tamanotora	Tamanotora	Tamanotora
468	1	Fujinoteru	Fujinoteru	Fujinoteru	Fujinoteru
469	1	Sh6taimu	Shotaimu	Shōtaimu	Shoutaimu
470	1	K6ga	Koga	Kōga	Kouga
471	1	Maniwayama	Maniwayama	Maniwayama	Maniwayama
472	1	Sanukiry5	Sanukiryu	Sanukiryū	Sanukiryuu
473	1	Daitensh6	Daitensho	Daitenshō	Daitenshou
474	1	Satomatsunaga	Satomatsunaga	Satomatsunaga	Satomatsunaga
475	1	Kyokush6ri	Kyokushori	Kyokushōri	Kyokushouri
476	1	Wakahomura	Wakahomura	Wakahomura	Wakahomura
477	1	Ogawa	Ogawa	Ogawa	Ogawa
478	1	Matsuzawa	Matsuzawa	Matsuzawa	Matsuzawa
479	1	Tomimaru	Tomimaru	Tomimaru	Tomimaru
480	1	Terutaka	Terutaka	Terutaka	Terutaka
481	1	Ibata	Ibata	Ibata	Ibata
482	1	Aratobi	Aratobi	Aratobi	Aratobi
483	1	Wakaarata	Wakaarata	Wakaarata	Wakaarata
484	1	Kikuchi	Kikuchi	Kikuchi	Kikuchi
485	1	Minami	Minami	Minami	Minami
486	1	Kyokurenma	Kyokurenma	Kyokurenma	Kyokurenma
487	1	Kat6	Kato	Katō	Katou
488	1	Takasu	Takasu	Takasu	Takasu
489	1	Ideno	Ideno	Ideno	Ideno
490	1	Kyokug6sei	Kyokugosei	Kyokugōsei	Kyokugousei
491	1	Yamane	Yamane	Yamane	Yamane
492	1	Tochigidake	Tochigidake	Tochigidake	Tochigidake
493	1	Watatani	Watatani	Watatani	Watatani
494	1	Azuma	Azuma	Azuma	Azuma
495	1	Hokutoizumi	Hokutoizumi	Hokutoizumi	Hokutoizumi
496	1	Tsuyasato	Tsuyasato	Tsuyasato	Tsuyasato
497	1	Asasakurai	Asasakurai	Asasakurai	Asasakurai
498	1	Matsugashima	Matsugashima	Matsugashima	Matsugashima
499	1	Hagane	Hagane	Hagane	Hagane
500	1	Sachinoyama	Sachinoyama	Sachinoyama	Sachinoyama
501	1	Hokuy6zan	Hokuyozan	Hokuyōzan	Hokuyouzan
502	1	Yukiamami	Yukiamami	Yukiamami	Yukiamami
503	1	Hidano	Hidano	Hidano	Hidano
504	1	Miyatani	Miyatani	Miyatani	Miyatani
504	2	Bish6maru	Bishomaru	Bishōmaru	Bishoumaru
505	1	Shibuya	Shibuya	Shibuya	Shibuya
506	1	Fujinonami	Fujinonami	Fujinonami	Fujinonami
507	1	S6noshun	Sonoshun	Sōnoshun	Sounoshun
508	1	Asatenmai	Asatenmai	Asatenmai	Asatenmai
509	1	Kakuh6	Kakuho	Kakuhō	Kakuhou
510	1	Mitsurufuji	Mitsurufuji	Mitsurufuji	Mitsurufuji
511	1	Yoshiazuma	Yoshiazuma	Yoshiazuma	Yoshiazuma
512	1	Kyokuhayate	Kyokuhayate	Kyokuhayate	Kyokuhayate
513	1	Motoazuma	Motoazuma	Motoazuma	Motoazuma
514	1	Chiyodaig6	Chiyodaigo	Chiyodaigō	Chiyodaigou
515	1	Futagawa	Futagawa	Futagawa	Futagawa
516	1	Dewanowaka	Dewanowaka	Dewanowaka	Dewanowaka
517	1	Kido	Kido	Kido	Kido
518	1	Asashiy5	Asashiyu	Asashiyū	Asashiyuu
519	1	Biganzan	Biganzan	Biganzan	Biganzan
520	1	Ikazuchiarata	Ikazuchiarata	Ikazuchiarata	Ikazuchiarata
521	1	Hish5yama	Hishuyama	Hishūyama	Hishuuyama
522	1	T6s6umi	Tosoumi	Tōsōumi	Tousouumi
523	1	Kokury5nami	Kokuryunami	Kokuryūnami	Kokuryuunami
524	1	Toranomaru	Toranomaru	Toranomaru	Toranomaru
525	1	Hokutonada	Hokutonada	Hokutonada	Hokutonada
526	1	Chiyofuku	Chiyofuku	Chiyofuku	Chiyofuku
527	1	Shinseid6	Shinseido	Shinseidō	Shinseidou
528	1	Asakawasumi	Asakawasumi	Asakawasumi	Asakawasumi
529	1	Hirose	Hirose	Hirose	Hirose
530	1	Sumiyoshi	Sumiyoshi	Sumiyoshi	Sumiyoshi
531	1	Kaigyokusei	Kaigyokusei	Kaigyokusei	Kaigyokusei
532	1	Yamauchi	Yamauchi	Yamauchi	Yamauchi
533	1	Wakaikki	Wakaikki	Wakaikki	Wakaikki
534	1	Seiseig6	Seiseigo	Seiseigō	Seiseigou
535	1	Tenichi	Tenichi	Tenichi	Tenichi
536	1	Kotoyoshino	Kotoyoshino	Kotoyoshino	Kotoyoshino
537	1	Chiyok6zan	Chiyokozan	Chiyokōzan	Chiyokouzan
538	1	G6kishin	Gokishin	Gōkishin	Goukishin
539	1	Toki6	Tokio	Tokiō	Tokiou
540	1	Urutora	Urutora	Urutora	Urutora
541	1	Kotodaig6	Kotodaigo	Kotodaigō	Kotodaigou
542	1	Hara	Hara	Hara	Hara
543	1	Daishish6	Daishisho	Daishishō	Daishishou
544	1	Kumanishiki	Kumanishiki	Kumanishiki	Kumanishiki
545	1	Ry5gi	Ryugi	Ryūgi	Ryuugi
546	1	Kototerao	Kototerao	Kototerao	Kototerao
547	1	Yamada	Yamada	Yamada	Yamada
548	1	Kaze6ki	Kazeoki	Kazeōki	Kazeouki
549	1	Wakahasegawa	Wakahasegawa	Wakahasegawa	Wakahasegawa
550	1	Tsurunofuji	Tsurunofuji	Tsurunofuji	Tsurunofuji
551	1	Setonory5	Setonoryu	Setonoryū	Setonoryuu
552	1	Sadanoj6	Sadanojo	Sadanojō	Sadanojou
553	1	9kuni	Okuni	Ōkuni	Ookuni
554	1	Bakukoshin	Bakukoshin	Bakukoshin	Bakukoshin
555	1	Shishimaru	Shishimaru	Shishimaru	Shishimaru
556	1	Chiyooume	Chiyooume	Chiyooume	Chiyooume
557	1	Azumayama	Azumayama	Azumayama	Azumayama
558	1	Kotohiranuma	Kotohiranuma	Kotohiranuma	Kotohiranuma
559	1	Kyokutaiy6	Kyokutaiyo	Kyokutaiyō	Kyokutaiyou
560	1	Kotofuno	Kotofuno	Kotofuno	Kotofuno
561	1	Tensei	Tensei	Tensei	Tensei
562	1	Kokubo	Kokubo	Kokubo	Kokubo
563	1	Usagifuji	Usagifuji	Usagifuji	Usagifuji
564	1	Kotokawabuchi	Kotokawabuchi	Kotokawabuchi	Kotokawabuchi
565	1	Chiyoshinzan	Chiyoshinzan	Chiyoshinzan	Chiyoshinzan
566	1	Akenoyama	Akenoyama	Akenoyama	Akenoyama
567	1	Kazenohana	Kazenohana	Kazenohana	Kazenohana
568	1	Wakasasaki	Wakasasaki	Wakasasaki	Wakasasaki
569	1	Uza	Uza	Uza	Uza
570	1	Chiyonotaka	Chiyonotaka	Chiyonotaka	Chiyonotaka
571	1	9kuniyama	Okuniyama	Ōkuniyama	Ookuniyama
572	1	Kotoishida	Kotoishida	Kotoishida	Kotoishida
573	1	Shimano	Shimano	Shimano	Shimano
574	1	Ky6nosato	Kyonosato	Kyōnosato	Kyounosato
575	1	Higonory5	Higonoryu	Higonoryū	Higonoryuu
576	1	Itakozakura	Itakozakura	Itakozakura	Itakozakura
577	1	Moriurara	Moriurara	Moriurara	Moriurara
578	1	Somanoshin	Somanoshin	Somanoshin	Somanoshin
579	1	Honda	Honda	Honda	Honda
580	1	Waka9nehara	Wakaonehara	Wakaōnehara	Wakaoonehara
581	1	T6gyokuk6	Togyokuko	Tōgyokukō	Tougyokukou
582	1	Fukufukumaru	Fukufukumaru	Fukufukumaru	Fukufukumaru
583	1	Anzakura	Anzakura	Anzakura	Anzakura
584	1	J6sh6y5	Joshoyu	Jōshōyū	Joushouyuu
585	1	Eisei	Eisei	Eisei	Eisei
586	1	Hokuto	Hokuto	Hokuto	Hokuto
587	1	Kuwae	Kuwae	Kuwae	Kuwae
588	1	Inoue	Inoue	Inoue	Inoue
589	1	Tengakufuji	Tengakufuji	Tengakufuji	Tengakufuji
590	1	Yamaguchi	Yamaguchi	Yamaguchi	Yamaguchi
590	2	Chiyoshinkai	Chiyoshinkai	Chiyoshinkai	Chiyoshinkai
591	1	Daik6	Daiko	Daikō	Daikou
592	1	Terunosato	Terunosato	Terunosato	Terunosato
593	1	Tadokoro	Tadokoro	Tadokoro	Tadokoro
594	1	9noj6	Onojo	Ōnojō	Oonojou
595	1	J6k6ki	Jokoki	Jōkōki	Joukouki
596	1	Takano	Takano	Takano	Takano
597	1	Toramusashi	Toramusashi	Toramusashi	Toramusashi
598	1	Sunamusashi	Sunamusashi	Sunamusashi	Sunamusashi
599	1	Matsunosato	Matsunosato	Matsunosato	Matsunosato
600	1	Hajime	Hajime	Hajime	Hajime
601	1	Shinmichi	Shinmichi	Shinmichi	Shinmichi
602	1	Haruto	Haruto	Haruto	Haruto
603	1	Adachi	Adachi	Adachi	Adachi
604	1	Komanokuni	Komanokuni	Komanokuni	Komanokuni
605	1	Kaizen	Kaizen	Kaizen	Kaizen
606	1	Daish6maru	Daishomaru	Daishōmaru	Daishoumaru
607	1	Tatsu6sh6	Tatsuosho	Tatsuōshō	Tatsuoushou
608	1	Asash6rei	Asashorei	Asashōrei	Asashourei
609	1	Nishiki6	Nishikio	Nishikiō	Nishikiou
610	1	Asahirai	Asahirai	Asahirai	Asahirai
\.


--
-- Name: achievements achievements_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.achievements
    ADD CONSTRAINT achievements_pkey PRIMARY KEY (basho_date, achievement_type, rikishi_id);


--
-- Name: basho basho_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.basho
    ADD CONSTRAINT basho_pkey PRIMARY KEY (rikishi_id, basho_date);


--
-- Name: rikishi rikishi_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.rikishi
    ADD CONSTRAINT rikishi_pkey PRIMARY KEY (rikishi_id);


--
-- Name: romanization romanization_pkey; Type: CONSTRAINT; Schema: public; Owner: postgres
--

ALTER TABLE ONLY public.romanization
    ADD CONSTRAINT romanization_pkey PRIMARY KEY (rikishi_id, iteration);


--
-- PostgreSQL database dump complete
--

\unrestrict ljLoAobGsmeujNfGA1WnxfrkL9LCiSkHbWmtUaDWSlsBLdAWY2aLbvkWjjDEers

