package com.api.cinetopia.services;

import com.api.cinetopia.dtos.SessionDTO;
import com.api.cinetopia.models.FilmCinema;
import com.api.cinetopia.repository.FilmCinemaRepository;
import jakarta.transaction.Transactional;
import org.springframework.stereotype.Service;
import java.util.Collection;
import java.util.List;

@Service
public class FilmCinemaService {
    private FilmCinemaRepository filmCinemaRepository;

    public FilmCinemaService(FilmCinemaRepository filmCinemaRepository) {
        this.filmCinemaRepository = filmCinemaRepository;
    }

    @Transactional
    public List<SessionDTO> getFilmSessionsByTitle(String title) {
        return this.filmCinemaRepository.findFilmCinemaWithSessionsByFilmTitle(title)
                .stream().map(FilmCinema::getSessions).flatMap(Collection::stream)
                .map(s ->
                        new SessionDTO(
                                s.getSessionDate().toString(),
                                s.getSessionTime().toString(),
                                s.getRoom().getName(),
                                s.getTags(),
                                s.getFilmCinema().getCinema().getName()
                        )).toList();
    }
}