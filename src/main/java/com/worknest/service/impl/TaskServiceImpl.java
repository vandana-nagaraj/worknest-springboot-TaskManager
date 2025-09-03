package com.worknest.service.impl;

import com.worknest.model.Task;
import com.worknest.model.TaskStatus;
import com.worknest.model.User;
import com.worknest.repository.TaskRepository;
import com.worknest.repository.UserRepository;
import com.worknest.service.TaskService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Service;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Set;
import java.util.HashSet;
import java.time.LocalDate;
import java.util.stream.Collectors;

@Service
@Transactional
public class TaskServiceImpl implements TaskService {

	@Autowired
	private TaskRepository taskRepository;

	@Autowired
	private UserRepository userRepository;

	@Override
	public Task createTask(String title, String description, Set<Long> assigneeIds, LocalDate startDate, LocalDate dueDate) {
		Task t = new Task();
		t.setTitle(title);
		t.setDescription(description);
		t.setStartDate(startDate);
		t.setDueDate(dueDate);
		
		// Save the task first to get an ID
		Long id = taskRepository.save(t);
		t.setId(id);
		
		// Add assignees if provided
		if (assigneeIds != null && !assigneeIds.isEmpty()) {
			for (Long userId : assigneeIds) {
				User user = userRepository.findById(userId);
				if (user != null) {
					t.addAssignee(user);
				}
			}
			taskRepository.update(t);
		}
		
		return t;
	}

	@Override
	public List<Task> listTasksForAssignee(Long userId) {
		User u = userRepository.findById(userId);
		if (u != null) {
			return u.getAssignedTasks().stream().collect(Collectors.toList());
		}
		return List.of();
	}

	@Override
	@Transactional
	public Task updateStatus(Long taskId, TaskStatus status) {
		Task t = taskRepository.findById(taskId);
		if (t != null) {
			t.setStatus(status);
			taskRepository.update(t);
		}
		return t;
	}

	@Override
	public Task findById(Long id) {
		return taskRepository.findById(id);
	}

	@Override
	public List<Task> listAllTasks() {
		return taskRepository.findAll();
	}

	@Override
	public Task updateTask(Long taskId, String title, String description, Set<Long> assigneeIds, LocalDate startDate, LocalDate dueDate, TaskStatus status) {
		Task t = taskRepository.findById(taskId);
		if (t == null) {
			return null;
		}
		if (title != null && !title.trim().isEmpty()) t.setTitle(title);
		if (description != null) t.setDescription(description);
		
		// Update assignees if provided
		if (assigneeIds != null) {
			// Clear current assignees
			Set<User> currentAssignees = new HashSet<>(t.getAssignees());
			for (User user : currentAssignees) {
				t.removeAssignee(user);
			}
			
			// Add new assignees
			for (Long userId : assigneeIds) {
				User user = userRepository.findById(userId);
				if (user != null) {
					t.addAssignee(user);
				}
			}
		}
		
		t.setStartDate(startDate);
		t.setDueDate(dueDate);
		if (status != null) t.setStatus(status);
		taskRepository.update(t);
		return t;
	}

	@Override
	public void deleteTask(Long taskId) {
		Task t = taskRepository.findById(taskId);
		if (t != null) {
			taskRepository.delete(t);
		}
	}

	@Override
	public void deleteAllTasks() {
		for (Task t : taskRepository.findAll()) {
			taskRepository.delete(t);
		}
	}
	
	@Override
	public void assignUserToTask(Long taskId, Long userId) {
		Task task = taskRepository.findById(taskId);
		User user = userRepository.findById(userId);
		
		if (task != null && user != null) {
			task.addAssignee(user);
			taskRepository.update(task);
		}
	}
	
	@Override
	public void removeUserFromTask(Long taskId, Long userId) {
		Task task = taskRepository.findById(taskId);
		User user = userRepository.findById(userId);
		
		if (task != null && user != null) {
			task.removeAssignee(user);
			taskRepository.update(task);
		}
	}
	
	@Override
	public Set<User> getTaskAssignees(Long taskId) {
		Task task = taskRepository.findById(taskId);
		return task != null ? task.getAssignees() : new HashSet<>();
	}
}

