CREATE TABLE FILM (
                                                                                  film_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
                                                                                  title VARCHAR(100) NOT NULL,
                                                                                  original_title VARCHAR(100) NOT NULL,
                                                                                  duration_minutes INTEGER NOT NULL CHECK (duration_minutes > 0),
                                                                                  debut_date DATE,
                                                                                  description VARCHAR(500),
                                                                                  cover VARCHAR(100),
                                                                                  currently_showing boolean
                                                            );

CREATE TABLE CATEGORY (
                          category_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
                          name VARCHAR(30) NOT NULL UNIQUE
);

CREATE TABLE CINE_ADDRESS (
                              address_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
                              street VARCHAR(50) NOT NULL,
                              street_number VARCHAR(10) NOT NULL,
                              neighborhood VARCHAR(50) NOT NULL,
                              city VARCHAR(30) NOT NULL,
                              state CHAR(2) NOT NULL
);

CREATE TABLE CINEMA (
                        cine_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
                        name VARCHAR(60) NOT NULL,
                        address_id INTEGER NOT NULL UNIQUE REFERENCES CINE_ADDRESS (address_id),
                        logo VARCHAR(100)
);

CREATE TABLE ACTOR (
                       actor_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
                       name VARCHAR(50) NOT NULL,
                       birth_date DATE NOT NULL
);

CREATE TABLE DIRECTOR (
                          director_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
                          name VARCHAR(50) NOT NULL,
                          birth_date DATE NOT NULL
);

CREATE TABLE TB_FILM_CATEGORY (
                                  film_id INTEGER NOT NULL REFERENCES FILM (film_id) ON DELETE CASCADE,
                                  category_id INTEGER NOT NULL REFERENCES CATEGORY (category_id) ON DELETE CASCADE,
                                  PRIMARY KEY (film_id, category_id)
);

CREATE TABLE TB_FILM_ACTOR (
                               film_id INTEGER NOT NULL REFERENCES FILM (film_id) ON DELETE CASCADE,
                               actor_id INTEGER NOT NULL REFERENCES ACTOR (actor_id) ON DELETE CASCADE,
                               character_name VARCHAR(50) NOT NULL,
                               PRIMARY KEY (film_id, actor_id)
);

CREATE TABLE TB_FILM_DIRECTOR (
                                  film_id INTEGER NOT NULL REFERENCES FILM (film_id) ON DELETE CASCADE,
                                  director_id INTEGER NOT NULL REFERENCES DIRECTOR (director_id) ON DELETE CASCADE,
                                  PRIMARY KEY (film_id, director_id)
);

CREATE TABLE TB_FILM_CINEMA (
                                tb_film_cinema_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
                                film_id   INTEGER NOT NULL REFERENCES FILM (film_id) ON DELETE CASCADE,
                                cinema_id INTEGER NOT NULL REFERENCES CINEMA (cine_id) ON DELETE CASCADE,
                                UNIQUE (film_id, cinema_id)
);

CREATE TABLE ROOM (
                      room_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
                      name VARCHAR(100) NOT NULL,
                      UNIQUE(name)
);

CREATE TABLE SESSION (
                         session_id INTEGER GENERATED ALWAYS AS IDENTITY PRIMARY KEY,
                         session_date DATE NOT NULL,
                         session_time TIME NOT NULL,
                         session_tag VARCHAR(30) NOT NULL,
                         room_id INTEGER NOT NULL,
                         tb_film_cinema_id INTEGER NOT NULL,
                         FOREIGN KEY (room_id) REFERENCES ROOM (room_id) ON DELETE CASCADE,
                         FOREIGN KEY (tb_film_cinema_id) REFERENCES TB_FILM_CINEMA (tb_film_cinema_id) ON DELETE CASCADE,
                         UNIQUE (room_id, session_date, session_time)
);