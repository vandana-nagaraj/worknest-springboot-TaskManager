<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.worknest.model.Task, com.worknest.model.User, com.worknest.model.Comment, com.worknest.model.TaskStatus" %>

<div class="container-fluid">
    <div class="row">
        <div class="col-12">
            <%-- Display error message if any --%>
            <% String errorMsg = (String) request.getAttribute("errorMessage"); 
               if (errorMsg != null) { 
            %>
                <div class="alert alert-danger alert-dismissible fade show" role="alert">
                    <i class="bi bi-exclamation-triangle me-2"></i><%= errorMsg %>
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            <% } 
            
               // Display success message if any
               String successMsg = (String) request.getAttribute("successMessage");
               if (successMsg != null) { 
            %>
                <div class="alert alert-success alert-dismissible fade show" role="alert">
                    <i class="bi bi-check-circle me-2"></i><%= successMsg %>
                    <button type="button" class="btn-close" data-bs-dismiss="alert"></button>
                </div>
            <% } %>
            <div class="d-flex justify-content-between align-items-center mb-4">
                <div>
                    <h2 class="mb-1">
                        <i class="bi bi-list-task text-primary me-2"></i>My Tasks
                    </h2>
                    <p class="text-muted mb-0">Manage and track your assigned tasks</p>
                </div>
                <div class="text-end">
                    <span class="badge bg-primary fs-6">
                                                 <i class="bi bi-check-circle me-1"></i><%= request.getAttribute("tasks") != null ? ((java.util.List)request.getAttribute("tasks")).size() : 0 %> Tasks
                    </span>
                </div>
            </div>

            <% if (request.getAttribute("tasks") == null || ((java.util.List)request.getAttribute("tasks")).isEmpty()) { %>
                <div class="text-center py-5">
                    <div class="empty-state-container">
                        <div class="empty-state-icon bg-light rounded-circle p-4 mx-auto mb-3">
                            <i class="bi bi-clipboard-check text-primary" style="font-size: 3rem;"></i>
                        </div>
                        <h4 class="fw-medium">No Tasks Assigned Yet</h4>
                        <p class="text-muted mb-4">You're all caught up! New tasks will appear here when they're assigned to you.</p>
                        <a href="<%= request.getContextPath() %>/dashboard" class="btn btn-primary rounded-pill px-4">
                            <i class="bi bi-house me-2"></i>Go to Dashboard
                        </a>
                    </div>
                </div>
            <% } else { %>
                <% 
                java.util.List<com.worknest.model.Task> tasks = (java.util.List<com.worknest.model.Task>)request.getAttribute("tasks");
                for (com.worknest.model.Task t : tasks) { 
                %>
                        <div class="card shadow-sm mb-4 hover-lift <%= t.isDelayed() ? "task-row delayed" : "task-row" %>">
                            <div class="card-body">
                                <div class="d-flex justify-content-between align-items-start mb-3">
                                    <div>
                                        <h5 class="card-title mb-1">
                                            <i class="bi bi-clipboard-check text-primary me-2"></i>
                                            <%= t.getTitle() %>
                                        </h5>
                                        <p class="card-text text-muted mb-2 text-truncate-2"><%= t.getDescription() %></p>
                                        <div class="d-flex flex-wrap gap-3 text-muted small">
                                            <span><i class="bi bi-calendar-event me-1"></i>Start: <%= t.getStartDate() %></span>
                                            <span><i class="bi bi-calendar-check me-1"></i>Due: <%= t.getDueDate() %></span>
                                            <% if (t.isDelayed()) { %>
                                                <span class="text-danger"><i class="bi bi-exclamation-triangle me-1"></i>Delayed</span>
                                            <% } %>
                                        </div>
                                        <div class="mt-2">
                                            <span class="text-muted small"><i class="bi bi-people me-1"></i>Assignees:</span>
                                            <% if (t.getAssignees() != null && !t.getAssignees().isEmpty()) { %>
                                                <% for (com.worknest.model.User assignee : t.getAssignees()) { %>
                                                    <span class="badge-assignee"><%= assignee.getUsername() %></span>
                                                <% } %>
                                            <% } else { %>
                                                <span class="badge-assignee">Unassigned</span>
                                            <% } %>
                                        </div>
                                    </div>
                                    <span class="badge status-<%= t.getStatus().toString().toLowerCase() %> fs-6">
                                        <%= t.getStatus() %>
                                    </span>
                                </div>
                                
                                <div class="card bg-light border-0 rounded mb-3">
                                    <div class="card-body">
                                        <h6 class="card-title mb-3">
                                            <i class="bi bi-arrow-repeat text-primary me-2"></i>Update Task Status
                                        </h6>
                                        <form id="statusForm-<%= t.getId() %>" method="post" action="<%= request.getContextPath() %>/tasks/<%= t.getId() %>/status" class="row g-2 align-items-center">
                                            <input type="hidden" name="_csrf" value="<%= request.getAttribute("_csrf") %>" />
                                            <div class="col-md-8 col-lg-6">
                                                <select name="status" class="form-select">
                                                    <% 
                                                    com.worknest.model.TaskStatus[] statuses = (com.worknest.model.TaskStatus[])request.getAttribute("statuses");
                                                    for (com.worknest.model.TaskStatus s : statuses) {
                                                        if (!s.toString().equals("DELAYED")) {
                                                    %>
                                                        <option value="<%= s %>" <%= t.getStatus().equals(s) ? "selected" : "" %>><%= s %></option>
                                                    <% 
                                                        }
                                                    } 
                                                    %>
                                                </select>
                                            </div>
                                            <div class="col-auto">
                                                <button type="submit" class="btn btn-primary">
                                                    <i class="bi bi-arrow-clockwise me-1"></i>Update Status
                                                </button>
                                            </div>
                                        </form>
                                    </div>
                                </div>
                                
                                <div class="card bg-light border-0 rounded mb-3">
                                    <div class="card-body">
                                        <h6 class="card-title mb-3">
                                            <i class="bi bi-chat-dots text-primary me-2"></i>Add Comment
                                        </h6>
                                        <form method="post" action="<%= request.getContextPath() %>/tasks/<%= t.getId() %>/comments" class="row g-2">
                                            <input type="hidden" name="_csrf" value="<%= request.getAttribute("_csrf") %>" />
                                            <div class="col">
                                                <input name="text" placeholder="Add your comment here..." class="form-control" required />
                                            </div>
                                            <div class="col-auto">
                                                <button type="submit" class="btn btn-primary">
                                                    <i class="bi bi-send me-1"></i>Submit
                                                </button>
                                            </div>
                                        </form>
                                    </div>
                                </div>
                                
                                <% if (t.getComments() != null && !t.getComments().isEmpty()) { %>
                                    <div class="mt-3">
                                        <h6 class="text-muted mb-3">
                                            <i class="bi bi-chat-left-text me-1"></i>Comments (<%= t.getComments().size() %>)
                                        </h6>
                                        <div class="list-group list-group-flush">
                                            <% for (com.worknest.model.Comment cmt : t.getComments()) { %>
                                                <div class="list-group-item border-0 px-3 py-3 bg-light rounded mb-2">
                                                    <div class="d-flex">
                                                        <div class="avatar-sm bg-primary-soft rounded-circle p-2 me-3 d-flex align-items-center justify-content-center">
                                                            <i class="bi bi-person-fill text-primary"></i>
                                                        </div>
                                                        <div>
                                                            <div class="d-flex align-items-center mb-1">
                                                                <span class="fw-medium"><%= cmt.getAuthor().getUsername() %></span>
                                                                <small class="text-muted ms-2"><%= cmt.getCreatedAt() %></small>
                                                            </div>
                                                            <p class="mb-0"><%= cmt.getText() %></p>
                                                        </div>
                                                    </div>
                                                </div>
                                            <% } %>
                                        </div>
                                    </div>
                                <% } %>
                            </div>
                        </div>
                <% } %>
            <% } %>
        </div>
    </div>
</div>
