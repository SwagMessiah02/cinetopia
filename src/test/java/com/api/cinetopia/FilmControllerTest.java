package com.api.cinetopia;

import com.api.cinetopia.controllers.FilmController;
import com.api.cinetopia.dtos.FilmDTO;
import com.api.cinetopia.services.FilmService;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.webmvc.test.autoconfigure.WebMvcTest;
import org.springframework.http.MediaType;
import org.springframework.test.context.bean.override.mockito.MockitoBean;
import org.springframework.test.web.servlet.MockMvc;
import static org.hamcrest.Matchers.containsInAnyOrder;
import static org.mockito.Mockito.*;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;
import java.util.ArrayList;
import java.util.Collections;
import java.util.List;
import java.util.Set;

@WebMvcTest(FilmController.class)
public class FilmControllerTest {
    @Autowired
    private MockMvc mockMvc;

    @MockitoBean
    private FilmService filmService;

    private final FilmDTO response = new FilmDTO("O Poderoso Chefão", "The Godfather", 175L,
                                               "1972-03-24", "A saga da família Corleone, uma poderosa dinastia mafiosa de Nova York, e a transformação de Michael, o filho caçula, quando precisa assumir o comando dos negócios do pai.",
                                               "covers/o-poderoso-chefao.jpg", true, Set.of("Drama", "Crime"), Collections.emptySet(), Collections.emptySet(), Collections.emptySet());

    @Test
    public void getFilmsTest() throws Exception {
        when(filmService.getFilmsByLocation("Recife")).thenReturn(List.of(response));

        mockMvc.perform(get("/api/films").param("city", "Recife"))
                .andExpectAll(
                        status().isOk(),
                        content().contentType(MediaType.APPLICATION_JSON),
                        jsonPath("$[0].title").value("O Poderoso Chefão"),
                        jsonPath("$[0].original_title").value("The Godfather"),
                        jsonPath("$[0].duration_minutes").value(175L),
                        jsonPath("$[0].debut_date").value("1972-03-24"),
                        jsonPath("$[0].description").value("A saga da família Corleone, uma poderosa dinastia mafiosa de Nova York, e a transformação de Michael, o filho caçula, quando precisa assumir o comando dos negócios do pai."),
                        jsonPath("$[0].cover").value("covers/o-poderoso-chefao.jpg"),
                        jsonPath("$[0].currently_showing").value(true),
                        jsonPath("$[0].categories").value(containsInAnyOrder("Drama", "Crime")),
                        jsonPath("$[0].actors").value(new ArrayList<>(0)),
                        jsonPath("$[0].directors").value(new ArrayList<>(0)),
                        jsonPath("$[0].cinemas").value(new ArrayList<>(0))
                );

        verify(filmService, times(1)).getFilmsByLocation("Recife");
    }

    @Test
    public void getFilmsTestWithUnexistedCityParam() throws Exception {
        when(filmService.getFilmsByLocation("")).thenReturn(new ArrayList<>(0));

        mockMvc.perform(get("/api/films").param("city", ""))
                .andExpectAll(
                        status().isNotFound(),
                        content().contentType(MediaType.APPLICATION_JSON),
                        jsonPath("$").isEmpty()
                );

        verify(filmService, times(1)).getFilmsByLocation("");
    }
}