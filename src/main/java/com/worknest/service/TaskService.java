package com.worknest.service;

import com.worknest.model.Task;
import com.worknest.model.TaskStatus;
import com.worknest.model.User;

import java.util.List;
import java.util.Set;
import java.time.LocalDate;

public interface TaskService {
	Task createTask(String title, String description, Set<Long> assigneeIds, LocalDate startDate, LocalDate dueDate);
	List<Task> listTasksForAssignee(Long userId);
	Task updateStatus(Long taskId, TaskStatus status);
	Task findById(Long id);
	List<Task> listAllTasks();
	Task updateTask(Long taskId, String title, String description, Set<Long> assigneeIds, LocalDate startDate, LocalDate dueDate, TaskStatus status);
	void deleteTask(Long taskId);
	void deleteAllTasks();
	void assignUserToTask(Long taskId, Long userId);
	void removeUserFromTask(Long taskId, Long userId);
	Set<User> getTaskAssignees(Long taskId);
}

