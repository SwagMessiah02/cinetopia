package com.api.cinetopia.controllers;

import com.api.cinetopia.dtos.SessionDTO;
import com.api.cinetopia.services.FilmCinemaService;
import org.springframework.http.HttpStatus;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;

import java.util.Collections;
import java.util.List;

@RestController
@RequestMapping("/api")
public class SessionController {
    private FilmCinemaService filmCinemaService;

    public SessionController(FilmCinemaService filmCinemaService) {
        this.filmCinemaService = filmCinemaService;
    }

    @GetMapping("/sessions")
    public ResponseEntity<List<SessionDTO>> sessions(@RequestParam String title) {
        List<SessionDTO> sessions = this.filmCinemaService.getFilmSessionsByTitle(title);
        if(sessions.isEmpty()) return ResponseEntity.status(HttpStatus.NOT_FOUND).body(Collections.emptyList());
        return ResponseEntity.ok(sessions);
    }
}
