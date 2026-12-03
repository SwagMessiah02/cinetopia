package com.api.cinetopia.repository;

import com.api.cinetopia.models.Cinema;
import org.springframework.data.jpa.repository.JpaRepository;
import org.springframework.data.jpa.repository.Query;
import java.util.List;

public interface CinemaRepository extends JpaRepository<Cinema, Long> {
    @Query("select c from Cinema c left join fetch c.address_id where c.address_id.city = :location")
    public List<Cinema> findCinemaByLocation(String location);
}