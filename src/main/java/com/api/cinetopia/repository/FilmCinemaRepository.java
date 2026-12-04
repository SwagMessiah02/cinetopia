package com.api.cinetopia.repository;

import com.api.cinetopia.models.FilmCinema;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import java.util.List;

public interface FilmCinemaRepository extends JpaRepository<FilmCinema, Long> {
    @Query("select fc from FilmCinema fc join fetch fc.film f join fetch fc.cinema " +
            "join fetch fc.sessions s join fetch s.room r where f.title = :title")
    public List<FilmCinema> findFilmCinemaWithSessionsByFilmTitle(String title);
}