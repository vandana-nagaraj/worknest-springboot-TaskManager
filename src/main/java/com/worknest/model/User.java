package com.worknest.model;

import javax.persistence.*;
import java.util.HashSet;
import java.util.Set;

import lombok.Getter;
import lombok.Setter;

@Entity
@Table(name = "users")
@Getter @Setter
public class User {
	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private Long id;

	@Column(nullable = false, unique = true)
	private String username;

	@Column(nullable = false)
	private String password;

	@Enumerated(EnumType.STRING)
	@Column(nullable = false)
	private UserRole role;
	
	@ManyToMany(fetch = FetchType.EAGER)
	@JoinTable(
		name = "user_task_assignments",
		joinColumns = @JoinColumn(name = "user_id"),
		inverseJoinColumns = @JoinColumn(name = "task_id")
	)
	private Set<Task> assignedTasks = new HashSet<>();

	@OneToMany(mappedBy = "author", cascade = CascadeType.ALL, orphanRemoval = true, fetch = FetchType.EAGER)
	private Set<Comment> comments = new HashSet<>();

	// Helper method to add a task
	public void addTask(Task task) {
		assignedTasks.add(task);
		task.getAssignees().add(this);
	}
	
	// Helper method to remove a task
	public void removeTask(Task task) {
		assignedTasks.remove(task);
		task.getAssignees().remove(this);
	}
}

