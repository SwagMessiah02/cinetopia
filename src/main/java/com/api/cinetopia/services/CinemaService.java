package com.api.cinetopia.services;

import com.api.cinetopia.dtos.CinemaDTO;
import com.api.cinetopia.models.Cinema;
import com.api.cinetopia.repository.CinemaRepository;
import jakarta.transaction.Transactional;
import org.springframework.stereotype.Service;
import java.util.List;

@Service
public class CinemaService {
    private CinemaRepository cinemaRepository;

    public CinemaService(CinemaRepository cinemaRepository) {
        this.cinemaRepository = cinemaRepository;
    }

    @Transactional
    public List<CinemaDTO> getCinemaByLocation(String location) {
        return this.cinemaRepository.findCinemaByLocation(location).stream().map(c ->
                new CinemaDTO(
                        c.getName(),
                        c.getAddress_id().getStreet() + ", "
                        + c.getAddress_id().getStreet_number() + " - "
                        + c.getAddress_id().getNeighborhood()
                        + ", " + c.getAddress_id().getCity(),
                "")).toList();
    }
}