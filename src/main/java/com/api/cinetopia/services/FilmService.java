package com.api.cinetopia.services;

import com.api.cinetopia.dtos.FilmDTO;
import com.api.cinetopia.models.Category;
import com.api.cinetopia.models.Film;
import com.api.cinetopia.repository.FilmRepository;
import jakarta.transaction.Transactional;
import org.springframework.stereotype.Service;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.stream.Collectors;

@Service
public class FilmService {
    private FilmRepository filmRepository;

    public FilmService(FilmRepository filmRepository) {
        this.filmRepository = filmRepository;
    }

    @Transactional
    public List<FilmDTO> getFilmsByLocation(String location) {
        List<Film> films = this.filmRepository.findFilmByLocation(location);
        List<FilmDTO> filmsdto = new ArrayList<>();

        for(Film f : films) {
            filmsdto.add(new FilmDTO(
                    f.getTitle(),
                    f.getOriginal_title(),
                    f.getDuration_minutes(),
                    f.getDebut_date().toString().split(" ")[0],
                    f.getDescription(),
                    f.getCover(),
                    f.getCurrently_showing() != null ? true : false,
                    f.getCategories().stream().map(Category::getName).collect(Collectors.toSet()),
                    Collections.emptySet(),
                    Collections.emptySet(),
                    Collections.emptySet()
            ));
        }

        return filmsdto;
    }
}
