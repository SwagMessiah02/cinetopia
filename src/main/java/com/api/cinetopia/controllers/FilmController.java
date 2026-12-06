package com.api.cinetopia.controllers;

import com.api.cinetopia.dtos.FilmDTO;
import com.api.cinetopia.services.FilmService;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.*;

import java.util.Collections;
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
        if(films.isEmpty()) return ResponseEntity.status(HttpStatus.NOT_FOUND).body(Collections.emptyList());
        return ResponseEntity.ok(films);
    }
}