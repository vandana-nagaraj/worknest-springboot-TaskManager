<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.worknest.model.Task, com.worknest.model.User, com.worknest.model.Comment, com.worknest.model.TaskStatus" %>
<!DOCTYPE html>
<html>
<head>
    <title>Task Detail - WorkNest</title>
    <%@ include file="_head.jspf" %>
</head>
<body class="theme-admin">
    <%@ include file="_header.jspf" %>
    <div class="container my-4">
<div class="d-flex align-items-center mb-4">
    <a href="<%= request.getContextPath() %>/admin" class="btn btn-outline-primary rounded-pill">
        <i class="bi bi-arrow-left me-2"></i>Back to Dashboard
    </a>
</div>

<div class="card border-0 shadow-sm mb-4">
    <div class="card-header bg-white py-3">
        <h5 class="mb-0 fw-bold">Task Details</h5>
    </div>
    <div class="card-body">
        <% 
        com.worknest.model.Task task = (com.worknest.model.Task)request.getAttribute("task");
        String statusClass = "";
        
        if (task.isDelayed()) {
            statusClass = "danger";
        } else if ("COMPLETED".equals(task.getStatus().toString())) {
            statusClass = "success";
        } else if ("IN_PROGRESS".equals(task.getStatus().toString())) {
            statusClass = "warning";
        } else {
            statusClass = "secondary";
        }
        %>
        
        <h3 class="mb-3"><%= task.getTitle() %></h3>
        
        <div class="row mb-3">
            <div class="col-md-6">
                <div class="d-flex align-items-center mb-2">
                    <div class="bg-light rounded-circle p-2 me-2">
                        <i class="bi bi-people text-primary"></i>
                    </div>
                    <div>
                        <p class="text-muted mb-0">Assigned to:</p>
                        <p class="mb-0 fw-medium">
                            <% if(task.getAssignees() != null && !task.getAssignees().isEmpty()) { %>
                                <% 
                                    StringBuilder assignees = new StringBuilder();
                                    for(User assignee : task.getAssignees()) {
                                        if(assignees.length() > 0) assignees.append(", ");
                                        assignees.append(assignee.getUsername());
                                    }
                                %>
                                <%= assignees.toString() %>
                            <% } else { %>
                                Not assigned
                            <% } %>
                        </p>
                    </div>
                </div>
            </div>
            
            <div class="col-md-6">
                <div class="d-flex align-items-center">
                    <div class="bg-light rounded-circle p-2 me-2">
                        <i class="bi bi-check2-circle text-primary"></i>
                    </div>
                    <div>
                        <p class="text-muted mb-0">Status:</p>
                        <span class="badge bg-<%= statusClass %> rounded-pill px-3">
                            <%= task.getStatus().toString().replace("_", " ") %>
                            <% if (task.isDelayed()) { %>
                                <i class="bi bi-exclamation-triangle-fill ms-1"></i>
                            <% } %>
                        </span>
                    </div>
                </div>
            </div>
        </div>
        
        <div class="mb-3">
            <h6 class="fw-bold mb-2">Description:</h6>
            <p class="mb-0"><%= task.getDescription() != null && !task.getDescription().isEmpty() ? task.getDescription() : "<em class='text-muted'>No description provided</em>" %></p>
        </div>
        
        <div class="d-flex align-items-center">
            <div class="bg-light rounded-circle p-2 me-2">
                <i class="bi bi-calendar-event text-primary"></i>
            </div>
            <div>
                <p class="text-muted mb-0">Timeline:</p>
                <p class="mb-0">Start: <span class="fw-medium"><%= task.getStartDate() %></span> • 
                Due: <span class="fw-medium <%= task.isDelayed() ? "text-danger" : "" %>"><%= task.getDueDate() %></span></p>
            </div>
        </div>
    </div>
</div>

<div class="card border-0 shadow-sm mb-4">
    <div class="card-header bg-white py-3 d-flex align-items-center">
        <i class="bi bi-pencil-square text-primary me-2"></i>
        <h5 class="mb-0 fw-bold">Edit Task</h5>
    </div>
    <div class="card-body">
        <form method="post" action="<%= request.getContextPath() %>/admin/tasks/<%= task.getId() %>/update">
            <input type="hidden" name="_csrf" value="<%= request.getAttribute("_csrf") %>" />
            <div class="mb-3">
                <label for="title" class="form-label">Task Title</label>
                <input type="text" class="form-control" id="title" name="title" value="<%= task.getTitle() %>" required>
            </div>
            <div class="col-md-6">
                <label class="form-label fw-medium">Status</label>
                <select name="status" class="form-select">
                    <% com.worknest.model.TaskStatus[] statuses = (com.worknest.model.TaskStatus[])request.getAttribute("statuses");
                       for (com.worknest.model.TaskStatus s : statuses) { %>
                        <option value="<%= s %>" <%= task.getStatus().equals(s) ? "selected" : "" %>><%= s.toString().replace("_", " ") %></option>
                    <% } %>
                </select>
            </div>
            <div class="col-12">
                <label class="form-label fw-medium">Description</label>
                <textarea name="description" class="form-control" rows="3"><%= task.getDescription() %></textarea>
            </div>
            <div class="col-md-6">
                <label class="form-label fw-medium">Start Date</label>
                <div class="input-group">
                    <span class="input-group-text"><i class="bi bi-calendar"></i></span>
                    <input type="date" name="startDate" class="form-control" value="<%= task.getStartDate() %>" />
                </div>
            </div>
            <div class="col-md-6">
                <label class="form-label fw-medium">Due Date</label>
                <div class="input-group">
                    <span class="input-group-text"><i class="bi bi-calendar"></i></span>
                    <input type="date" name="dueDate" class="form-control" value="<%= task.getDueDate() %>" />
                </div>
            </div>
            <div class="col-12">
                <label class="form-label fw-medium">Assignees</label>
                <select name="assigneeIds" class="form-select" multiple size="4">
                    <% java.util.List users = (java.util.List) request.getAttribute("users");
                       java.util.Set<com.worknest.model.User> assignees = task.getAssignees();
                       if (users != null) {
                           for (Object uo : users) {
                               com.worknest.model.User u = (com.worknest.model.User) uo; 
                               boolean isAssigned = assignees != null && assignees.contains(u);
                       %>
                               <option value="<%= u.getId() %>" <%= isAssigned ? "selected" : "" %>><%= u.getUsername() %> (<%= u.getRole() %>)</option>
                    <%     }
                       } %>
                </select>
                <div class="form-text"><i class="bi bi-info-circle me-1"></i>Hold Ctrl/Cmd to select multiple users</div>
            </div>
        </div>
        <div class="mt-4">
            <button type="submit" class="btn btn-primary">
                <i class="bi bi-save me-2"></i>Save Changes
            </button>
            <a class="btn btn-outline-secondary ms-2" href="<%= request.getContextPath() %>/admin">
                <i class="bi bi-x-circle me-2"></i>Cancel
            </a>
        </div>
    </div>
</div>

<div class="card border-0 shadow-sm mb-4">
    <div class="card-header bg-white py-3 d-flex align-items-center">
        <i class="bi bi-trash text-danger me-2"></i>
        <h5 class="mb-0 fw-bold">Danger Zone</h5>
    </div>
    <div class="card-body">
        <div class="alert alert-danger">
            <i class="bi bi-exclamation-triangle-fill me-2"></i>
            <strong>Warning:</strong> Deleting this task will permanently remove it and all associated data.
        </div>
        <form method="post" action="<%= request.getContextPath() %>/admin/tasks/<%= task.getId() %>/delete">
            <input type="hidden" name="_csrf" value="<%= request.getAttribute("_csrf") %>" />
            <button type="submit" class="btn btn-danger">
                <i class="bi bi-trash"></i> Delete Task
            </button>
        </form>
    </div>
</div>

<div class="card border-0 shadow-sm mb-4">
    <div class="card-header bg-white py-3 d-flex align-items-center justify-content-between">
        <div class="d-flex align-items-center">
            <i class="bi bi-chat-left-text text-primary me-2"></i>
            <h5 class="mb-0 fw-bold">Comments</h5>
        </div>
        <span class="badge bg-primary rounded-pill">
            <%= task.getComments() != null ? task.getComments().size() : 0 %>
        </span>
    </div>
    <div class="card-body">
        <% 
        if (task.getComments() == null || task.getComments().isEmpty()) {
        %>
            <div class="text-center py-4">
                <div class="mb-3">
                    <i class="bi bi-chat-square text-muted" style="font-size: 2rem;"></i>
                </div>
                <p class="text-muted mb-0">No comments yet.</p>
            </div>
        <% } else { %>
            <div class="comment-list mb-4">
                <% for (com.worknest.model.Comment c : task.getComments()) { %>
                    <div class="list-group-item border-0 px-3 py-3 bg-light rounded mb-2">
                        <div class="d-flex">
                            <div class="avatar-sm bg-primary-soft rounded-circle p-2 me-3 d-flex align-items-center justify-content-center">
                                <i class="bi bi-person-fill text-primary"></i>
                            </div>
                            <div>
                                <div class="d-flex align-items-center mb-1">
                                    <span class="fw-medium"><%= c.getAuthor() != null ? c.getAuthor().getUsername() : "Unknown" %></span>
                                    <small class="text-muted ms-2"><%= c.getCreatedAt() != null ? c.getCreatedAt() : "" %></small>
                                </div>
                                <p class="mb-0"><%= c.getText() %></p>
                            </div>
                        </div>
                    </div>
                <% } %>
            </div>
        <% } %>
        
        <!-- Add Comment Form -->
        <form method="post" action="<%= request.getContextPath() %>/admin/tasks/<%= task.getId() %>/comments/add" class="mt-3">
            <input type="hidden" name="_csrf" value="<%= request.getAttribute("_csrf") %>" />
            <div class="d-flex">
                <div class="avatar-sm bg-primary-soft rounded-circle p-2 me-3 d-flex align-items-center justify-content-center">
                    <i class="bi bi-person-fill text-primary"></i>
                </div>
                <div class="flex-grow-1">
                    <div class="form-floating mb-3">
                        <textarea class="form-control" placeholder="Add a comment" id="commentText" name="text" style="height: 100px" required></textarea>
                        <label for="commentText">Add a comment</label>
                    </div>
                    <div class="text-end">
                        <button type="submit" class="btn btn-primary">
                            <i class="bi bi-send me-2"></i>Post Comment
                        </button>
                    </div>
                </div>
            </div>
        </form>
    </div>
</div>
</div>
</body>
</html>

