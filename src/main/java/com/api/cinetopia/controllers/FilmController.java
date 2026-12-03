package com.api.cinetopia.controllers;

import com.api.cinetopia.dtos.FilmDTO;
import com.api.cinetopia.services.FilmService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;
import java.util.List;

@RestController
@RequestMapping("/api")
public class FilmController {
    private FilmService filmService;

    public FilmController(FilmService filmService) {
        this.filmService = filmService;
    }

    @GetMapping("/films")
    public ResponseEntity<List<FilmDTO>> films(@RequestParam String city) {
        List<FilmDTO> films = this.filmService.getFilmsByLocation(city);
        return ResponseEntity.ok(films);
    }
}