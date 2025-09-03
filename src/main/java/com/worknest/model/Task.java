package com.worknest.model;

import javax.persistence.*;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.HashSet;
import java.util.Set;

import lombok.Getter;
import lombok.Setter;

@Entity
@Table(name = "tasks")
@Getter @Setter
public class Task {
	@Id
	@GeneratedValue(strategy = GenerationType.IDENTITY)
	private Long id;

	@Column(nullable = false)
	private String title;

	@Column(length = 2000)
	private String description;

	@Enumerated(EnumType.STRING)
	@Column(nullable = false)
	private TaskStatus status = TaskStatus.PENDING;

	@ManyToMany(mappedBy = "assignedTasks", fetch = FetchType.EAGER)
	private Set<User> assignees = new HashSet<>();

	@Column(nullable = false)
	private LocalDateTime createdAt = LocalDateTime.now();

	@Column
	private LocalDate startDate;

	@Column
	private LocalDate dueDate;

	@OneToMany(mappedBy = "task", cascade = CascadeType.ALL, orphanRemoval = true, fetch = FetchType.EAGER)
	private Set<Comment> comments = new HashSet<>();
	
	// Helper method to add an assignee
	public void addAssignee(User user) {
		assignees.add(user);
		user.getAssignedTasks().add(this);
	}
	
	// Helper method to remove an assignee
	public void removeAssignee(User user) {
		assignees.remove(user);
		user.getAssignedTasks().remove(this);
	}
	
	@Transient
	public boolean isDelayed() {
		return dueDate != null && status != TaskStatus.COMPLETED && dueDate.isBefore(LocalDate.now());
	}
}

