package com.admintareas.administrador_tareas_back.model;

import jakarta.persistence.Embeddable;

@Embeddable
public class ChecklistItem {

    // Lo genera el frontend con Date.now()
    private Long id;

    private String text;

    private boolean completed;

    public ChecklistItem() {
    }

    public Long getId() {
        return id;
    }

    public void setId(Long id) {
        this.id = id;
    }

    public String getText() {
        return text;
    }

    public void setText(String text) {
        this.text = text;
    }

    public boolean isCompleted() {
        return completed;
    }

    public void setCompleted(boolean completed) {
        this.completed = completed;
    }
}
