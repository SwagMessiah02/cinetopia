package com.api.cinetopia.models;

import jakarta.persistence.*;
import java.util.Date;
import java.util.Set;

@Entity
@Table(name = "film")
public class Film {
    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    @Column(name = "film_id")
    private Long Id;
    @Column
    private String title;
    @Column
    private String original_title;
    @Column
    private Long duration_minutes;
    @Column
    private Date debut_date;
    @Column
    private String description;
    @Column
    private String cover;
    @Column
    private Boolean currently_showing;
    @ManyToMany(fetch = FetchType.LAZY)
    @JoinTable(name="tb_film_category",
                joinColumns = @JoinColumn(name = "film_id"),
                inverseJoinColumns = @JoinColumn(name = "category_id"))
    @Column
    private Set<Category> categories;
    @ManyToMany(fetch = FetchType.LAZY)
    @JoinTable(name = "tb_film_actor",
                joinColumns = @JoinColumn(name = "film_id"),
                inverseJoinColumns = @JoinColumn(name = "actor_id"))
    @Column
    private Set<Actor> actors;
    @ManyToMany(fetch = FetchType.LAZY)
    @JoinTable(name = "tb_film_director",
            joinColumns = @JoinColumn(name = "film_id"),
            inverseJoinColumns = @JoinColumn(name = "director_id"))
    @Column
    private Set<Director> directors;
    @ManyToMany(fetch = FetchType.LAZY)
    @JoinTable(name = "tb_film_cinema",
            joinColumns = @JoinColumn(name = "film_id"),
            inverseJoinColumns = @JoinColumn(name = "cinema_id"))
    @Column
    private Set<Cinema> cinemas;

    public Film() {}

    public Set<Category> getCategories() {
        return categories;
    }

    public void setCategories(Set<Category> categories) {
        this.categories = categories;
    }

    public Long getId() {
        return Id;
    }

    public void setId(Long id) {
        Id = id;
    }

    public String getTitle() {
        return title;
    }

    public void setTitle(String title) {
        this.title = title;
    }

    public String getOriginal_title() {
        return original_title;
    }

    public void setOriginal_title(String original_title) {
        this.original_title = original_title;
    }

    public Long getDuration_minutes() {
        return duration_minutes;
    }

    public void setDuration_minutes(Long duration_minutes) {
        this.duration_minutes = duration_minutes;
    }

    public Date getDebut_date() {
        return debut_date;
    }

    public void setDebut_date(Date debut_date) {
        this.debut_date = debut_date;
    }

    public String getDescription() {
        return description;
    }

    public void setDescription(String description) {
        this.description = description;
    }

    public String getCover() {
        return cover;
    }

    public void setCover(String cover) {
        this.cover = cover;
    }

    public Set<Actor> getActors() {
        return actors;
    }

    public void setActors(Set<Actor> actors) {
        this.actors = actors;
    }

    public Set<Director> getDirectors() {
        return directors;
    }

    public void setDirectors(Set<Director> directors) {
        this.directors = directors;
    }

    public Set<Cinema> getCinemas() {
        return cinemas;
    }

    public void setCinemas(Set<Cinema> cinemas) {
        this.cinemas = cinemas;
    }

    public Boolean getCurrently_showing() {
        return currently_showing;
    }

    public void setCurrently_showing(Boolean currently_showing) {
        this.currently_showing = currently_showing;
    }
}