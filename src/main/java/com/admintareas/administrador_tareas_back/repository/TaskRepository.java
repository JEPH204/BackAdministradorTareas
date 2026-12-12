package com.admintareas.administrador_tareas_back.repository;

import com.admintareas.administrador_tareas_back.model.Task;
import org.springframework.data.jpa.repository.JpaRepository;

public interface TaskRepository extends JpaRepository<Task, Long> {
}
