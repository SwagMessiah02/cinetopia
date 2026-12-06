package com.api.cinetopia;

import com.api.cinetopia.controllers.SessionController;
import com.api.cinetopia.dtos.SessionDTO;
import com.api.cinetopia.services.FilmCinemaService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.webmvc.test.autoconfigure.WebMvcTest;
import org.springframework.http.MediaType;
import org.springframework.test.context.bean.override.mockito.MockitoBean;
import org.springframework.test.web.servlet.MockMvc;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;
import static org.mockito.Mockito.*;
import org.junit.jupiter.api.Test;

import java.util.ArrayList;
import java.util.List;

@WebMvcTest(SessionController.class)
public class SessionControllerTest {
    @Autowired
    private MockMvc mockMvc;

    @MockitoBean
    private FilmCinemaService filmCinemaService;

    private final SessionDTO sessionDTO = new SessionDTO("2026-12-06", "17:00", "Sala Aurora 1",
            "Legendado 2D", "Cine Aurora");

    @Test
    public void getSessionsTest() throws Exception {
        when(filmCinemaService.getFilmSessionsByTitle("O Poderoso Chefão")).thenReturn(List.of(sessionDTO));

        mockMvc.perform(get("/api/sessions").param("title", "O Poderoso Chefão"))
                .andExpectAll(
                        status().isOk(),
                        content().contentType(MediaType.APPLICATION_JSON),
                        jsonPath("$[0].date").value("2026-12-06"),
                        jsonPath("$[0].time").value("17:00"),
                        jsonPath("$[0].room").value("Sala Aurora 1"),
                        jsonPath("$[0].tag").value("Legendado 2D"),
                        jsonPath("$[0].cinema").value("Cine Aurora")
                );

        verify(filmCinemaService, times(1)).getFilmSessionsByTitle("O Poderoso Chefão");
    }

    @Test
    public void getSessionsTestWithUnexistedTitleParam() throws Exception {
        when(filmCinemaService.getFilmSessionsByTitle("")).thenReturn(new ArrayList<>(0));

        mockMvc.perform(get("/api/sessions").param("title", ""))
                .andExpectAll(
                        status().isNotFound(),
                        content().contentType(MediaType.APPLICATION_JSON),
                        jsonPath("$").isEmpty()
                );

        verify(filmCinemaService, times(1)).getFilmSessionsByTitle("");
    }
}