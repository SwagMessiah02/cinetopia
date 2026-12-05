package com.api.cinetopia;

import com.api.cinetopia.models.FilmCinema;
import com.api.cinetopia.services.FilmCinemaService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.webmvc.test.autoconfigure.WebMvcTest;
import org.springframework.test.context.bean.override.mockito.MockitoBean;
import org.springframework.test.web.servlet.MockMvc;

@WebMvcTest(FilmCinema.class)
public class FilmCinemaControllerTest {

    @Autowired
    private MockMvc mockMvc;

    @MockitoBean
    private FilmCinemaService filmCinemaService;
}
