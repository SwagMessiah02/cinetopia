package com.api.cinetopia.repository;

import com.api.cinetopia.models.Film;
import org.springframework.data.jpa.repository.EntityGraph;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import java.util.List;
import java.util.Optional;

public interface FilmRepository extends JpaRepository<Film, Long> {
    @Query("select f from Film f where f.title = :title")
    public Optional<Film> findFilmByTitle(String title);

    @EntityGraph(attributePaths = "categories")
    @Query("select f from Film f where exists (select 1 from f.cinemas c where c.address_id.city = :location)")
    public List<Film> findFilmByLocation(String location);

    @Query("select f from Film f left join fetch f.categories where f.title = :title")
    public Optional<Film> findFilmCategoryByTitle(String title);

    @Query("select f from Film f left join fetch f.actors where f.title = :title")
    public Optional<Film> findFilmActorByTitle(String title);

    @Query("select f from Film f left join fetch f.directors where f.title = :title")
    public Optional<Film> findFilmDirectorByTitle(String title);

    @Query("select f from Film f left join fetch f.cinemas where f.title = :title")
    public Optional<Film> findFilmCinemaByTitle(String title);

    @Query("select f from Film f left join fetch f.categories " +
            "left join fetch f.actors left join fetch f.directors " +
            "left join fetch f.cinemas where f.title = :title")
    public Optional<Film> findFilmAllByTitle(String title);
}