package com.api.cinetopia.repository;

import com.api.cinetopia.models.Film;
import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import java.util.List;

public interface FilmRepository extends JpaRepository<Film, Long> {
    @EntityGraph(attributePaths = "categories")
    @Query("select f from Film f where exists (select 1 from f.cinemas c where c.address_id.city = :location)")
    public List<Film> findFilmByLocation(String location);
}