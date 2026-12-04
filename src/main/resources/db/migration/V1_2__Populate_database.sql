-- =====================================================================
-- Script de carga de dados (PostgreSQL)
-- 15 filmes + dados para todas as tabelas do esquema.
--
-- As colunas de ID são GENERATED ALWAYS, então nenhum ID é informado
-- manualmente. Os relacionamentos são resolvidos por chaves naturais
-- (original_title, name, street + street_number etc.).
-- Cinemas e endereços são FICTÍCIOS.
-- =====================================================================

BEGIN;

-- ---------------------------------------------------------------------
-- 1) CATEGORY
-- ---------------------------------------------------------------------
INSERT INTO CATEGORY (name) VALUES
                                ('Ação'),
                                ('Animação'),
                                ('Aventura'),
                                ('Comédia'),
                                ('Crime'),
                                ('Drama'),
                                ('Fantasia'),
                                ('Ficção Científica'),
                                ('Romance'),
                                ('Suspense');

-- ---------------------------------------------------------------------
-- 2) CINE_ADDRESS
-- ---------------------------------------------------------------------
INSERT INTO CINE_ADDRESS (street, street_number, neighborhood, city, state) VALUES
                                                                                ('Avenida Paulista',   '1500', 'Bela Vista', 'São Paulo',      'SP'),
                                                                                ('Avenida Atlântica',  '2200', 'Copacabana', 'Rio de Janeiro', 'RJ'),
                                                                                ('Avenida Afonso Pena', '980', 'Centro',     'Belo Horizonte', 'MG'),
                                                                                ('Rua da Aurora',       '410', 'Boa Vista',  'Recife',         'PE');

-- ---------------------------------------------------------------------
-- 3) CINEMA (address_id resolvido por rua + número)
-- ---------------------------------------------------------------------
INSERT INTO CINEMA (name, address_id, logo)
SELECT v.name, a.address_id, v.logo
FROM (VALUES
          ('Cine Aurora',    'Avenida Paulista',    '1500', 'logos/cine-aurora.png'),
          ('Cine Atlântico', 'Avenida Atlântica',   '2200', 'logos/cine-atlantico.png'),
          ('Cine Horizonte', 'Avenida Afonso Pena',  '980', 'logos/cine-horizonte.png'),
          ('Cine Recife',    'Rua da Aurora',        '410', 'logos/cine-recife.png')
     ) AS v(name, street, street_number, logo)
         JOIN CINE_ADDRESS a
              ON a.street = v.street
                  AND a.street_number = v.street_number;

-- ---------------------------------------------------------------------
-- 4) ROOM (o nome é único globalmente, por isso inclui o cinema)
-- ---------------------------------------------------------------------
INSERT INTO ROOM (name) VALUES
                            ('Sala Aurora 1'),
                            ('Sala Aurora 2'),
                            ('Sala Aurora 3'),
                            ('Sala Atlântico 1'),
                            ('Sala Atlântico 2'),
                            ('Sala Atlântico 3'),
                            ('Sala Horizonte 1'),
                            ('Sala Horizonte 2'),
                            ('Sala Recife 1'),
                            ('Sala Recife 2');

-- ---------------------------------------------------------------------
-- 5) FILM (15 filmes)
-- ---------------------------------------------------------------------
INSERT INTO FILM (title, original_title, duration_minutes, debut_date, description, cover, currently_showing) VALUES
                                                                                                                  ('Um Sonho de Liberdade',
                                                                                                                   'The Shawshank Redemption', 142, '1994-09-23',
                                                                                                                   'Injustamente condenado pelo assassinato da esposa, um banqueiro enfrenta a rotina brutal da prisão de Shawshank e constrói uma amizade duradoura que o ajuda a manter a esperança viva.',
                                                                                                                   'covers/um-sonho-de-liberdade.jpg', false),

                                                                                                                  ('O Poderoso Chefão',
                                                                                                                   'The Godfather', 175, '1972-03-24',
                                                                                                                   'A saga da família Corleone, uma poderosa dinastia mafiosa de Nova York, e a transformação de Michael, o filho caçula, quando precisa assumir o comando dos negócios do pai.',
                                                                                                                   'covers/o-poderoso-chefao.jpg', true),

                                                                                                                  ('Batman: O Cavaleiro das Trevas',
                                                                                                                   'The Dark Knight', 152, '2008-07-18',
                                                                                                                   'Batman, o comissário Gordon e o promotor Harvey Dent unem forças contra o crime em Gotham, mas um criminoso anárquico conhecido como Coringa mergulha a cidade no caos.',
                                                                                                                   'covers/batman-o-cavaleiro-das-trevas.jpg', true),

                                                                                                                  ('A Origem',
                                                                                                                   'Inception', 148, '2010-07-16',
                                                                                                                   'Dom Cobb é um ladrão especializado em roubar segredos do subconsciente durante o sono. Para voltar para casa, ele aceita a missão inversa: implantar uma ideia na mente de um herdeiro.',
                                                                                                                   'covers/a-origem.jpg', true),

                                                                                                                  ('Pulp Fiction: Tempo de Violência',
                                                                                                                   'Pulp Fiction', 154, '1994-10-14',
                                                                                                                   'Histórias entrelaçadas de dois assassinos de aluguel, um boxeador em fuga, a esposa de um chefão e dois assaltantes de lanchonete, contadas fora da ordem cronológica em Los Angeles.',
                                                                                                                   'covers/pulp-fiction.jpg', false),

                                                                                                                  ('Matrix',
                                                                                                                   'The Matrix', 136, '1999-03-31',
                                                                                                                   'Um hacker descobre que a realidade em que vive é uma simulação criada por máquinas e se junta a um grupo de rebeldes para libertar a humanidade.',
                                                                                                                   'covers/matrix.jpg', true),

                                                                                                                  ('Cidade de Deus',
                                                                                                                   'Cidade de Deus', 130, '2002-08-30',
                                                                                                                   'Do crescimento do crime organizado nos anos 1960 a 1980, o filme acompanha Buscapé, jovem que sonha ser fotógrafo, e a ascensão e queda de traficantes em uma favela carioca.',
                                                                                                                   'covers/cidade-de-deus.jpg', true),

                                                                                                                  ('Central do Brasil',
                                                                                                                   'Central do Brasil', 113, '1998-04-03',
                                                                                                                   'Dora, ex-professora que escreve cartas para analfabetos na estação, acaba acompanhando um menino órfão em uma viagem pelo sertão do Nordeste em busca do pai dele.',
                                                                                                                   'covers/central-do-brasil.jpg', false),

                                                                                                                  ('O Auto da Compadecida',
                                                                                                                   'O Auto da Compadecida', 104, '2000-09-15',
                                                                                                                   'Os amigos João Grilo e Chicó vivem de pequenos golpes no sertão nordestino e, quando suas trapaças os levam a julgamento, precisam contar com a ajuda da Compadecida.',
                                                                                                                   'covers/o-auto-da-compadecida.jpg', true),

                                                                                                                  ('Parasita',
                                                                                                                   'Gisaengchung', 132, '2019-05-30',
                                                                                                                   'A família Kim, desempregada e moradora de um semiporão, se infiltra aos poucos na casa de uma família rica, até que um segredo inesperado ameaça o plano.',
                                                                                                                   'covers/parasita.jpg', true),

                                                                                                                  ('Interestelar',
                                                                                                                   'Interstellar', 169, '2014-11-07',
                                                                                                                   'Com a Terra à beira do colapso, um ex-piloto da NASA lidera uma missão através de um buraco de minhoca em busca de um novo lar para a humanidade.',
                                                                                                                   'covers/interestelar.jpg', true),

                                                                                                                  ('Forrest Gump: O Contador de Histórias',
                                                                                                                   'Forrest Gump', 142, '1994-07-06',
                                                                                                                   'Forrest, um homem de bom coração e pouca instrução, atravessa décadas da história americana e testemunha momentos marcantes, sempre movido pelo amor de Jenny.',
                                                                                                                   'covers/forrest-gump.jpg', false),

                                                                                                                  ('O Senhor dos Anéis: A Sociedade do Anel',
                                                                                                                   'The Lord of the Rings: The Fellowship of the Ring', 178, '2001-12-19',
                                                                                                                   'O jovem hobbit Frodo herda um anel de poder sombrio e parte com uma sociedade de heróis para destruí-lo nas chamas da Montanha da Perdição.',
                                                                                                                   'covers/senhor-dos-aneis-sociedade-do-anel.jpg', true),

                                                                                                                  ('Titanic',
                                                                                                                   'Titanic', 194, '1997-12-19',
                                                                                                                   'Em 1912, a jovem aristocrata Rose e o artista Jack se apaixonam a bordo do transatlântico Titanic, pouco antes de sua trágica colisão com um iceberg.',
                                                                                                                   'covers/titanic.jpg', false),

                                                                                                                  ('Toy Story: Um Mundo de Aventuras',
                                                                                                                   'Toy Story', 81, '1995-11-22',
                                                                                                                   'O cowboy Woody, brinquedo favorito de Andy, vê sua posição ameaçada pela chegada do astronauta Buzz Lightyear, e os dois precisam se unir para voltar para casa.',
                                                                                                                   'covers/toy-story.jpg', true);

-- ---------------------------------------------------------------------
-- 6) ACTOR
-- ---------------------------------------------------------------------
INSERT INTO ACTOR (name, birth_date) VALUES
                                         ('Tim Robbins',            '1958-10-16'),
                                         ('Morgan Freeman',         '1937-06-01'),
                                         ('Marlon Brando',          '1924-04-03'),
                                         ('Al Pacino',              '1940-04-25'),
                                         ('Christian Bale',         '1974-01-30'),
                                         ('Heath Ledger',           '1979-04-04'),
                                         ('Leonardo DiCaprio',      '1974-11-11'),
                                         ('Joseph Gordon-Levitt',   '1981-02-17'),
                                         ('John Travolta',          '1954-02-18'),
                                         ('Samuel L. Jackson',      '1948-12-21'),
                                         ('Uma Thurman',            '1970-04-29'),
                                         ('Keanu Reeves',           '1964-09-02'),
                                         ('Carrie-Anne Moss',       '1967-08-21'),
                                         ('Laurence Fishburne',     '1961-07-30'),
                                         ('Seu Jorge',              '1970-06-08'),
                                         ('Alice Braga',            '1983-04-15'),
                                         ('Matheus Nachtergaele',   '1969-01-03'),
                                         ('Fernanda Montenegro',    '1929-10-16'),
                                         ('Marília Pêra',           '1943-01-22'),
                                         ('Selton Mello',           '1972-12-30'),
                                         ('Song Kang-ho',           '1967-01-17'),
                                         ('Choi Woo-shik',          '1990-03-26'),
                                         ('Matthew McConaughey',    '1969-11-04'),
                                         ('Anne Hathaway',          '1982-11-12'),
                                         ('Jessica Chastain',       '1977-03-24'),
                                         ('Tom Hanks',              '1956-07-09'),
                                         ('Robin Wright',           '1966-04-08'),
                                         ('Elijah Wood',            '1981-01-28'),
                                         ('Ian McKellen',           '1939-05-25'),
                                         ('Viggo Mortensen',        '1958-10-20'),
                                         ('Kate Winslet',           '1975-10-05'),
                                         ('Tim Allen',              '1953-06-13');

-- ---------------------------------------------------------------------
-- 7) DIRECTOR
-- ---------------------------------------------------------------------
INSERT INTO DIRECTOR (name, birth_date) VALUES
                                            ('Frank Darabont',          '1959-01-28'),
                                            ('Francis Ford Coppola',    '1939-04-07'),
                                            ('Christopher Nolan',       '1970-07-30'),
                                            ('Quentin Tarantino',       '1963-03-27'),
                                            ('Lana Wachowski',          '1965-06-21'),
                                            ('Lilly Wachowski',         '1967-12-29'),
                                            ('Fernando Meirelles',      '1955-11-09'),
                                            ('Walter Salles',           '1956-04-12'),
                                            ('Guel Arraes',             '1953-12-12'),
                                            ('Bong Joon-ho',            '1969-09-14'),
                                            ('Robert Zemeckis',         '1952-05-14'),
                                            ('Peter Jackson',           '1961-10-31'),
                                            ('James Cameron',           '1954-08-16'),
                                            ('John Lasseter',           '1957-01-12');

-- ---------------------------------------------------------------------
-- 8) TB_FILM_CATEGORY
-- ---------------------------------------------------------------------
INSERT INTO TB_FILM_CATEGORY (film_id, category_id)
SELECT f.film_id, c.category_id
FROM (VALUES
          ('The Shawshank Redemption', 'Drama'),
          ('The Shawshank Redemption', 'Crime'),

          ('The Godfather', 'Crime'),
          ('The Godfather', 'Drama'),

          ('The Dark Knight', 'Ação'),
          ('The Dark Knight', 'Crime'),
          ('The Dark Knight', 'Drama'),

          ('Inception', 'Ficção Científica'),
          ('Inception', 'Ação'),
          ('Inception', 'Suspense'),

          ('Pulp Fiction', 'Crime'),
          ('Pulp Fiction', 'Drama'),

          ('The Matrix', 'Ficção Científica'),
          ('The Matrix', 'Ação'),

          ('Cidade de Deus', 'Crime'),
          ('Cidade de Deus', 'Drama'),

          ('Central do Brasil', 'Drama'),

          ('O Auto da Compadecida', 'Comédia'),
          ('O Auto da Compadecida', 'Aventura'),

          ('Gisaengchung', 'Drama'),
          ('Gisaengchung', 'Suspense'),

          ('Interstellar', 'Ficção Científica'),
          ('Interstellar', 'Aventura'),
          ('Interstellar', 'Drama'),

          ('Forrest Gump', 'Drama'),
          ('Forrest Gump', 'Romance'),
          ('Forrest Gump', 'Comédia'),

          ('The Lord of the Rings: The Fellowship of the Ring', 'Fantasia'),
          ('The Lord of the Rings: The Fellowship of the Ring', 'Aventura'),
          ('The Lord of the Rings: The Fellowship of the Ring', 'Ação'),

          ('Titanic', 'Romance'),
          ('Titanic', 'Drama'),

          ('Toy Story', 'Animação'),
          ('Toy Story', 'Aventura'),
          ('Toy Story', 'Comédia')
     ) AS v(original_title, category_name)
         JOIN FILM f     ON f.original_title = v.original_title
         JOIN CATEGORY c ON c.name = v.category_name;

-- ---------------------------------------------------------------------
-- 9) TB_FILM_ACTOR
-- ---------------------------------------------------------------------
INSERT INTO TB_FILM_ACTOR (film_id, actor_id, character_name)
SELECT f.film_id, a.actor_id, v.character_name
FROM (VALUES
          ('The Shawshank Redemption', 'Tim Robbins',          'Andy Dufresne'),
          ('The Shawshank Redemption', 'Morgan Freeman',       'Red'),

          ('The Godfather', 'Marlon Brando',                   'Vito Corleone'),
          ('The Godfather', 'Al Pacino',                       'Michael Corleone'),

          ('The Dark Knight', 'Christian Bale',                'Bruce Wayne / Batman'),
          ('The Dark Knight', 'Heath Ledger',                  'Coringa'),

          ('Inception', 'Leonardo DiCaprio',                   'Dom Cobb'),
          ('Inception', 'Joseph Gordon-Levitt',                'Arthur'),

          ('Pulp Fiction', 'John Travolta',                    'Vincent Vega'),
          ('Pulp Fiction', 'Samuel L. Jackson',                'Jules Winnfield'),
          ('Pulp Fiction', 'Uma Thurman',                      'Mia Wallace'),

          ('The Matrix', 'Keanu Reeves',                       'Neo'),
          ('The Matrix', 'Carrie-Anne Moss',                   'Trinity'),
          ('The Matrix', 'Laurence Fishburne',                 'Morpheus'),

          ('Cidade de Deus', 'Seu Jorge',                      'Mané Galinha'),
          ('Cidade de Deus', 'Alice Braga',                    'Angélica'),
          ('Cidade de Deus', 'Matheus Nachtergaele',           'Sandro Cenoura'),

          ('Central do Brasil', 'Fernanda Montenegro',         'Dora'),
          ('Central do Brasil', 'Marília Pêra',                'Irene'),

          ('O Auto da Compadecida', 'Matheus Nachtergaele',    'João Grilo'),
          ('O Auto da Compadecida', 'Selton Mello',            'Chicó'),

          ('Gisaengchung', 'Song Kang-ho',                     'Kim Ki-taek'),
          ('Gisaengchung', 'Choi Woo-shik',                    'Kim Ki-woo'),

          ('Interstellar', 'Matthew McConaughey',              'Cooper'),
          ('Interstellar', 'Anne Hathaway',                    'Amelia Brand'),
          ('Interstellar', 'Jessica Chastain',                 'Murph'),

          ('Forrest Gump', 'Tom Hanks',                        'Forrest Gump'),
          ('Forrest Gump', 'Robin Wright',                     'Jenny Curran'),

          ('The Lord of the Rings: The Fellowship of the Ring', 'Elijah Wood',     'Frodo Bolseiro'),
          ('The Lord of the Rings: The Fellowship of the Ring', 'Ian McKellen',    'Gandalf'),
          ('The Lord of the Rings: The Fellowship of the Ring', 'Viggo Mortensen', 'Aragorn'),

          ('Titanic', 'Leonardo DiCaprio',                     'Jack Dawson'),
          ('Titanic', 'Kate Winslet',                          'Rose DeWitt Bukater'),

          ('Toy Story', 'Tom Hanks',                           'Woody (voz)'),
          ('Toy Story', 'Tim Allen',                           'Buzz Lightyear (voz)')
     ) AS v(original_title, actor_name, character_name)
         JOIN FILM f  ON f.original_title = v.original_title
         JOIN ACTOR a ON a.name = v.actor_name;

-- ---------------------------------------------------------------------
-- 10) TB_FILM_DIRECTOR
-- ---------------------------------------------------------------------
INSERT INTO TB_FILM_DIRECTOR (film_id, director_id)
SELECT f.film_id, d.director_id
FROM (VALUES
          ('The Shawshank Redemption', 'Frank Darabont'),
          ('The Godfather',            'Francis Ford Coppola'),
          ('The Dark Knight',          'Christopher Nolan'),
          ('Inception',                'Christopher Nolan'),
          ('Pulp Fiction',             'Quentin Tarantino'),
          ('The Matrix',               'Lana Wachowski'),
          ('The Matrix',               'Lilly Wachowski'),
          ('Cidade de Deus',           'Fernando Meirelles'),
          ('Central do Brasil',        'Walter Salles'),
          ('O Auto da Compadecida',    'Guel Arraes'),
          ('Gisaengchung',             'Bong Joon-ho'),
          ('Interstellar',             'Christopher Nolan'),
          ('Forrest Gump',             'Robert Zemeckis'),
          ('The Lord of the Rings: The Fellowship of the Ring', 'Peter Jackson'),
          ('Titanic',                  'James Cameron'),
          ('Toy Story',                'John Lasseter')
     ) AS v(original_title, director_name)
         JOIN FILM f     ON f.original_title = v.original_title
         JOIN DIRECTOR d ON d.name = v.director_name;

-- ---------------------------------------------------------------------
-- 11) TB_FILM_CINEMA (filmes em cartaz em cada cinema)
-- ---------------------------------------------------------------------
INSERT INTO TB_FILM_CINEMA (film_id, cinema_id)
SELECT f.film_id, c.cine_id
FROM (VALUES
          -- Cine Aurora
          ('The Dark Knight',          'Cine Aurora'),
          ('Inception',                'Cine Aurora'),
          ('Interstellar',             'Cine Aurora'),
          ('The Matrix',               'Cine Aurora'),
          ('Gisaengchung',             'Cine Aurora'),
          ('The Godfather',            'Cine Aurora'),
          -- Cine Atlântico
          ('Cidade de Deus',           'Cine Atlântico'),
          ('O Auto da Compadecida',    'Cine Atlântico'),
          ('The Dark Knight',          'Cine Atlântico'),
          ('Toy Story',                'Cine Atlântico'),
          ('The Lord of the Rings: The Fellowship of the Ring', 'Cine Atlântico'),
          ('Interstellar',             'Cine Atlântico'),
          -- Cine Horizonte
          ('Inception',                'Cine Horizonte'),
          ('Cidade de Deus',           'Cine Horizonte'),
          ('The Matrix',               'Cine Horizonte'),
          ('Toy Story',                'Cine Horizonte'),
          ('Gisaengchung',             'Cine Horizonte'),
          -- Cine Recife
          ('O Auto da Compadecida',    'Cine Recife'),
          ('The Godfather',            'Cine Recife'),
          ('The Lord of the Rings: The Fellowship of the Ring', 'Cine Recife'),
          ('Cidade de Deus',           'Cine Recife'),
          ('Toy Story',                'Cine Recife')
     ) AS v(original_title, cinema_name)
         JOIN FILM f   ON f.original_title = v.original_title
         JOIN CINEMA c ON c.name = v.cinema_name;

-- ---------------------------------------------------------------------
-- 12) SESSION (sessões de 04/12/2026 a 06/12/2026)
-- ---------------------------------------------------------------------
INSERT INTO SESSION (session_date, session_time, session_tag, room_id, tb_film_cinema_id)
SELECT v.session_date, v.session_time, v.session_tag, r.room_id, fc.tb_film_cinema_id
FROM (VALUES
          -- Cine Aurora
          ('The Dark Knight',       'Cine Aurora',    'Sala Aurora 1',    DATE '2026-12-04', TIME '19:00', 'Legendado 2D'),
          ('The Dark Knight',       'Cine Aurora',    'Sala Aurora 1',    DATE '2026-12-05', TIME '19:00', 'Legendado 2D'),
          ('Inception',             'Cine Aurora',    'Sala Aurora 2',    DATE '2026-12-04', TIME '20:30', 'Legendado 2D'),
          ('Interstellar',          'Cine Aurora',    'Sala Aurora 3',    DATE '2026-12-04', TIME '18:00', 'Legendado 2D'),
          ('Interstellar',          'Cine Aurora',    'Sala Aurora 3',    DATE '2026-12-05', TIME '18:00', 'Legendado 2D'),
          ('The Matrix',            'Cine Aurora',    'Sala Aurora 2',    DATE '2026-12-05', TIME '21:00', 'Dublado 2D'),
          ('Gisaengchung',          'Cine Aurora',    'Sala Aurora 3',    DATE '2026-12-04', TIME '21:30', 'Legendado 2D'),
          ('The Godfather',         'Cine Aurora',    'Sala Aurora 1',    DATE '2026-12-06', TIME '17:00', 'Legendado 2D'),

          -- Cine Atlântico
          ('Cidade de Deus',        'Cine Atlântico', 'Sala Atlântico 1', DATE '2026-12-04', TIME '19:30', 'Nacional'),
          ('Cidade de Deus',        'Cine Atlântico', 'Sala Atlântico 1', DATE '2026-12-05', TIME '19:30', 'Nacional'),
          ('O Auto da Compadecida', 'Cine Atlântico', 'Sala Atlântico 2', DATE '2026-12-05', TIME '16:00', 'Nacional'),
          ('The Dark Knight',       'Cine Atlântico', 'Sala Atlântico 3', DATE '2026-12-05', TIME '20:00', 'Dublado 2D'),
          ('Toy Story',             'Cine Atlântico', 'Sala Atlântico 2', DATE '2026-12-05', TIME '14:00', 'Dublado 2D'),
          ('Toy Story',             'Cine Atlântico', 'Sala Atlântico 2', DATE '2026-12-06', TIME '14:00', 'Dublado 2D'),
          ('The Lord of the Rings: The Fellowship of the Ring',
           'Cine Atlântico', 'Sala Atlântico 3', DATE '2026-12-06', TIME '15:00', 'Legendado 2D'),
          ('Interstellar',          'Cine Atlântico', 'Sala Atlântico 1', DATE '2026-12-06', TIME '21:00', 'Dublado 2D'),

          -- Cine Horizonte
          ('Inception',             'Cine Horizonte', 'Sala Horizonte 1', DATE '2026-12-04', TIME '20:00', 'Dublado 2D'),
          ('Cidade de Deus',        'Cine Horizonte', 'Sala Horizonte 2', DATE '2026-12-04', TIME '21:00', 'Nacional'),
          ('The Matrix',            'Cine Horizonte', 'Sala Horizonte 1', DATE '2026-12-05', TIME '20:00', 'Legendado 2D'),
          ('Toy Story',             'Cine Horizonte', 'Sala Horizonte 2', DATE '2026-12-05', TIME '15:00', 'Dublado 2D'),
          ('Gisaengchung',          'Cine Horizonte', 'Sala Horizonte 2', DATE '2026-12-06', TIME '19:00', 'Legendado 2D'),

          -- Cine Recife
          ('O Auto da Compadecida', 'Cine Recife',    'Sala Recife 1',    DATE '2026-12-04', TIME '18:30', 'Nacional'),
          ('The Godfather',         'Cine Recife',    'Sala Recife 2',    DATE '2026-12-05', TIME '20:00', 'Legendado 2D'),
          ('Toy Story',             'Cine Recife',    'Sala Recife 1',    DATE '2026-12-05', TIME '15:30', 'Dublado 2D'),
          ('The Lord of the Rings: The Fellowship of the Ring',
           'Cine Recife',    'Sala Recife 1',    DATE '2026-12-06', TIME '16:00', 'Dublado 2D'),
          ('Cidade de Deus',        'Cine Recife',    'Sala Recife 2',    DATE '2026-12-06', TIME '19:30', 'Nacional')
     ) AS v(original_title, cinema_name, room_name, session_date, session_time, session_tag)
         JOIN FILM f           ON f.original_title = v.original_title
         JOIN CINEMA c         ON c.name = v.cinema_name
         JOIN TB_FILM_CINEMA fc ON fc.film_id = f.film_id AND fc.cinema_id = c.cine_id
         JOIN ROOM r           ON r.name = v.room_name;

COMMIT;

-- ---------------------------------------------------------------------
-- Conferência: quantidade de linhas por tabela
-- Esperado: FILM 15 | CATEGORY 10 | CINE_ADDRESS 4 | CINEMA 4 | ACTOR 32
--           DIRECTOR 14 | ROOM 10 | TB_FILM_CATEGORY 35 | TB_FILM_ACTOR 35
--           TB_FILM_DIRECTOR 16 | TB_FILM_CINEMA 22 | SESSION 26
-- ---------------------------------------------------------------------
SELECT 'FILM' AS tabela, COUNT(*) AS total FROM FILM
UNION ALL SELECT 'CATEGORY',         COUNT(*) FROM CATEGORY
UNION ALL SELECT 'CINE_ADDRESS',     COUNT(*) FROM CINE_ADDRESS
UNION ALL SELECT 'CINEMA',           COUNT(*) FROM CINEMA
UNION ALL SELECT 'ACTOR',            COUNT(*) FROM ACTOR
UNION ALL SELECT 'DIRECTOR',         COUNT(*) FROM DIRECTOR
UNION ALL SELECT 'ROOM',             COUNT(*) FROM ROOM
UNION ALL SELECT 'TB_FILM_CATEGORY', COUNT(*) FROM TB_FILM_CATEGORY
UNION ALL SELECT 'TB_FILM_ACTOR',    COUNT(*) FROM TB_FILM_ACTOR
UNION ALL SELECT 'TB_FILM_DIRECTOR', COUNT(*) FROM TB_FILM_DIRECTOR
UNION ALL SELECT 'TB_FILM_CINEMA',   COUNT(*) FROM TB_FILM_CINEMA
UNION ALL SELECT 'SESSION',          COUNT(*) FROM SESSION;