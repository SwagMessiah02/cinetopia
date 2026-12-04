package com.api.cinetopia.repository;

import com.api.cinetopia.models.Film;
import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import java.util.List;

public interface FilmRepository extends JpaRepository<Film, Long> {
    @EntityGraph(attributePaths = "categories")
    @Query("select f from Film f join fetch f.filmCinemas fc " +
            "join fetch fc.cinema c join fetch c.address_id a where a.city = :location")
    public List<Film> findFilmByLocation(String location);
}