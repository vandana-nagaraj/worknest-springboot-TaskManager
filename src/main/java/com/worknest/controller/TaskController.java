package com.worknest.controller;

import com.worknest.model.Task;
import com.worknest.model.TaskStatus;
import com.worknest.model.User;
import com.worknest.service.CommentService;
import com.worknest.service.TaskService;
import com.worknest.service.UserService;
import org.springframework.beans.factory.annotation.Autowired;
import org.springframework.stereotype.Controller;
import org.springframework.ui.Model;
import org.springframework.web.bind.annotation.*;
import org.springframework.web.servlet.mvc.support.RedirectAttributes;
import org.springframework.transaction.annotation.Transactional;

import javax.servlet.http.HttpServletRequest;
import javax.servlet.http.HttpSession;
import java.util.List;
import java.util.Set;

@Controller
public class TaskController {

	@Autowired
	private TaskService taskService;

	@Autowired
	private CommentService commentService;
	
	@Autowired
	private UserService userService;

	private Long currentUserId(HttpSession session) {
		Object uid = session.getAttribute("userId");
		return uid == null ? null : (Long) uid;
	}

	@GetMapping("/tasks")
	public String myTasks(Model model, HttpSession session) {
		Long uid = currentUserId(session);
		if (uid == null) return "redirect:/login";
		List<Task> tasks = taskService.listTasksForAssignee(uid);
		System.out.println("TaskController: found " + tasks.size() + " tasks for user " + uid);
		for (Task t : tasks) {
			System.out.println("TaskController: Task ID=" + t.getId() + ", Title=" + t.getTitle() + ", Assignees=" + 
			(t.getAssignees() != null && !t.getAssignees().isEmpty() ? 
			t.getAssignees().stream().map(u -> u.getId().toString()).reduce("", (a, b) -> a + ", " + b) : "none"));
		}
		model.addAttribute("tasks", tasks);
		model.addAttribute("statuses", TaskStatus.values());
		return "tasks";
	}

	@PostMapping("/tasks/{id}/status")
	public String updateStatus(@PathVariable("id") Long id,
	                          @RequestParam("status") String status,
	                          HttpSession session,
	                          RedirectAttributes redirectAttributes) {
	
try {
			System.out.println("TaskController: updateStatus called for taskId=" + id + ", status=" + status);
			Long uid = currentUserId(session);
			System.out.println("TaskController: currentUserId from session=" + uid);
			
			if (uid == null) {
			    redirectAttributes.addFlashAttribute("errorMessage", "You must be logged in to update task status.");
			    return "redirect:/login";
			}
			
			Task task = taskService.findById(id);
			System.out.println("TaskController: found task=" + (task != null ? task.getTitle() : "null"));
			
			if (task == null) {
				System.out.println("TaskController: updateStatus task not found id=" + id);
				redirectAttributes.addFlashAttribute("errorMessage", "Task not found.");
				return "redirect:/tasks";
			}
			
			// Check if the current user is one of the assignees
			Set<User> assignees = taskService.getTaskAssignees(id);
			User currentUser = userService.findById(uid);
			boolean isAssignee = currentUser != null && assignees.stream()
			    .anyMatch(user -> user.getId().equals(currentUser.getId()));
			
			System.out.println("TaskController: user is assignee: " + isAssignee + ", uid=" + uid);
			if (!isAssignee) {
				System.out.println("TaskController: updateStatus rejected. uid=" + uid + ", taskId=" + id);
				redirectAttributes.addFlashAttribute("errorMessage", "You can only update your own tasks.");
				return "redirect:/tasks";
			}

			TaskStatus newStatus = TaskStatus.valueOf(status.toUpperCase());
			taskService.updateStatus(id, newStatus);
			redirectAttributes.addFlashAttribute("success", "Task status updated successfully");
		} catch (IllegalArgumentException e) {
			redirectAttributes.addFlashAttribute("error", "Invalid status: " + status);
		} catch (Exception e) {
			e.printStackTrace();
			redirectAttributes.addFlashAttribute("error", "Error updating task status");
		}
		return "redirect:/tasks";
	}

	@PostMapping("/tasks/{id}/comments")
	public String addComment(@PathVariable("id") Long id,
	                        @RequestParam("text") String text,
	                        HttpSession session) {
		Long uid = currentUserId(session);
		if (uid == null) return "redirect:/login";
		Task task = taskService.findById(id);
		if (task == null) {
			return "redirect:/tasks";
		}
		
		// Check if the current user is one of the assignees
		Set<User> assignees = taskService.getTaskAssignees(id);
		User currentUser = userService.findById(uid);
		boolean isAssignee = assignees.contains(currentUser);
		
		if (!isAssignee) {
			return "redirect:/tasks";
		}
		
		commentService.addComment(id, uid, text);
		return "redirect:/tasks";
	}
}

