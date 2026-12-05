package com.api.cinetopia;

import com.api.cinetopia.controllers.CinemaController;
import com.api.cinetopia.dtos.CinemaDTO;
import com.api.cinetopia.services.CinemaService;
import org.junit.jupiter.api.Test;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.boot.webmvc.test.autoconfigure.WebMvcTest;
import org.springframework.http.MediaType;
import org.springframework.test.context.bean.override.mockito.MockitoBean;
import org.springframework.test.web.servlet.MockMvc;

import java.util.List;

import static org.mockito.Mockito.*;
import static org.springframework.test.web.servlet.request.MockMvcRequestBuilders.get;
import static org.springframework.test.web.servlet.result.MockMvcResultMatchers.*;

@WebMvcTest(CinemaController.class)
public class CinemaControllerTest {
    @Autowired
    private MockMvc mockMvc;

    @MockitoBean
    private CinemaService cinemaService;

    private CinemaDTO cinemaDTO = new CinemaDTO("Cine Recife",
            "Rua da Aurora, 410 - Boa Vista, Recife", "logos/cine-recife.png");

    @Test
    public void getCinemasTest() throws Exception {
        when(cinemaService.getCinemaByLocation("Recife")).thenReturn(List.of(cinemaDTO));

        mockMvc.perform(get("/api/cinemas").param("city", "Recife"))
                .andExpectAll(
                    status().isOk(),
                    content().contentType(MediaType.APPLICATION_JSON),
                    jsonPath("$[0].name").value("Cine Recife"),
                    jsonPath("$[0].address").value("Rua da Aurora, 410 - Boa Vista, Recife"),
                    jsonPath("$[0].logo").value("logos/cine-recife.png"));

        verify(cinemaService).getCinemaByLocation("Recife");
    }
}