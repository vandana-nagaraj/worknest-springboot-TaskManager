package com.worknest.repository;

import com.worknest.model.Task;
import com.worknest.model.User;

import java.util.List;
import java.util.Set;

public interface TaskRepository extends GenericDao<Task, Long> {
	// This method is kept for backward compatibility
	@Deprecated
	List<Task> findByAssignee(User assignee);
	
	// New methods for many-to-many relationship
	List<Task> findByAssigneeIn(Set<User> assignees);
}

