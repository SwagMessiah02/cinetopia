package com.api.cinetopia.dtos;

import java.util.Set;

public record FilmDTO (String title, String original_title, Long duration_minutes, String debut_date, String description,
                       String cover, Boolean currently_showing, Set<String> categories, Set<String> cinemas, Set<String> actors, Set<String> directors){}
