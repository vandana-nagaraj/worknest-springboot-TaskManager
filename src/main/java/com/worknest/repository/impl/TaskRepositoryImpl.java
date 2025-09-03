package com.worknest.repository.impl;

import com.worknest.model.Task;
import com.worknest.model.User;
import com.worknest.repository.TaskRepository;
import org.hibernate.query.Query;
import org.springframework.stereotype.Repository;

import java.util.List;
import java.util.Set;

@Repository
public class TaskRepositoryImpl extends GenericDaoHibernate<Task, Long> implements TaskRepository {
	@Override
	@Deprecated
	public List<Task> findByAssignee(User assignee) {
		// This implementation is kept for backward compatibility
		// It will return tasks where the user is one of the assignees
		Query<Task> q = currentSession().createQuery(
			"select t from Task t join t.assignees a where a = :assignee order by t.createdAt desc", 
			Task.class
		);
		q.setParameter("assignee", assignee);
		return q.list();
	}
	
	@Override
	public List<Task> findByAssigneeIn(Set<User> assignees) {
		Query<Task> q = currentSession().createQuery(
			"select distinct t from Task t join t.assignees a where a in :assignees order by t.createdAt desc", 
			Task.class
		);
		q.setParameterList("assignees", assignees);
		return q.list();
	}
}

