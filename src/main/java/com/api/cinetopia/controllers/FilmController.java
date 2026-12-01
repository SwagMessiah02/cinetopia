package com.api.cinetopia.controllers;

import com.api.cinetopia.dtos.FilmDTO;
import com.api.cinetopia.dtos.FilmRequestDTO;
import com.api.cinetopia.repository.FilmRepository;
import com.api.cinetopia.services.FilmService;
import jakarta.transaction.Transactional;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestBody;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RestController;
import java.util.List;

@RestController
@RequestMapping("/api")
public class FilmController {
    private FilmRepository repository;
    private FilmService filmService;

    public FilmController(FilmRepository repository, FilmService filmService) {
        this.repository = repository;
        this.filmService = filmService;
    }

    @GetMapping("/films")
    @Transactional
    public ResponseEntity<List<FilmDTO>> films(@RequestBody FilmRequestDTO location) {
        List<FilmDTO> films = filmService.getFilmsByLocation(location.location());
        return ResponseEntity.ok(films);
    }
}
