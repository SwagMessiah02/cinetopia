package com.api.cinetopia.controllers;

import com.api.cinetopia.dtos.CinemaDTO;
import com.api.cinetopia.services.CinemaService;
import org.springframework.http.ResponseEntity;
import org.springframework.web.bind.annotation.GetMapping;
import org.springframework.web.bind.annotation.RequestMapping;
import org.springframework.web.bind.annotation.RequestParam;
import org.springframework.web.bind.annotation.RestController;
import java.util.List;

@RestController
@RequestMapping("/api")
public class CinemaController {
    private CinemaService cinemaService;

    public CinemaController(CinemaService cinemaService) {
        this.cinemaService = cinemaService;
    }

    @GetMapping("/cinemas")
    public ResponseEntity<List<CinemaDTO>> cinemas(@RequestParam String city) {
        List<CinemaDTO> cinemas = this.cinemaService.getCinemaByLocation(city);
        return ResponseEntity.ok(cinemas);
    }
}