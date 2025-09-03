<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.worknest.model.Task, com.worknest.model.User, com.worknest.model.Comment, com.worknest.model.TaskStatus" %>

<div class="container-fluid">
    <!-- Welcome Section -->
    <div class="row mb-4">
        <div class="col-12">
            <div class="card bg-gradient-primary text-white shadow-lg rounded-lg">
                <div class="card-body p-4">
                    <div class="d-flex align-items-center">
                        <div class="avatar-lg bg-white text-primary rounded-circle p-3 me-4">
                            <i class="bi bi-person-workspace" style="font-size: 2rem;"></i>
                        </div>
                        <div>
                            <h2 class="card-title fw-bold mb-1">
                                <% if(request.getAttribute("welcomeMessage") != null) { %>
                                    <%= request.getAttribute("welcomeMessage") %>
                                <% } else { %>
                                    Welcome back, <%= request.getAttribute("username") %>!
                                <% } %>
                            </h2>
                            <p class="card-text opacity-75">Here's your task overview for today.</p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Statistics Cards -->
    <div class="row mb-4">
        <div class="col-md-4 mb-3 mb-md-0">
            <div class="card border-0 shadow-sm h-100 hover-lift">
                <div class="card-body d-flex align-items-center p-4">
                    <div class="icon-box bg-primary-soft rounded-circle p-3 me-3">
                        <i class="bi bi-list-task text-primary" style="font-size: 2rem;"></i>
                    </div>
                    <div>
                        <h3 class="fw-bold mb-0"><%= request.getAttribute("totalTasks") %></h3>
                        <p class="text-muted mb-0">Total Tasks</p>
                    </div>
                    <div class="ms-auto">
                        <div class="progress" style="height: 40px; width: 40px;">
                            <div class="progress-bar bg-primary" role="progressbar" style="width: 100%" aria-valuenow="100" aria-valuemin="0" aria-valuemax="100"></div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <div class="col-md-4 mb-3 mb-md-0">
            <div class="card border-0 shadow-sm h-100 hover-lift">
                <div class="card-body d-flex align-items-center p-4">
                    <div class="icon-box bg-warning-soft rounded-circle p-3 me-3">
                        <i class="bi bi-clock text-warning" style="font-size: 2rem;"></i>
                    </div>
                    <div>
                        <h3 class="fw-bold mb-0"><%= request.getAttribute("pendingTasks") %></h3>
                        <p class="text-muted mb-0">Pending Tasks</p>
                    </div>
                    <div class="ms-auto">
                        <div class="progress" style="height: 40px; width: 40px;">
                            <div class="progress-bar bg-warning" role="progressbar" 
                                style="width: <%= Integer.parseInt(request.getAttribute("totalTasks").toString()) > 0 ? 
                                    (Integer.parseInt(request.getAttribute("pendingTasks").toString()) * 100 / Integer.parseInt(request.getAttribute("totalTasks").toString())) : 0 %>%" 
                                aria-valuenow="<%= Integer.parseInt(request.getAttribute("totalTasks").toString()) > 0 ? 
                                    (Integer.parseInt(request.getAttribute("pendingTasks").toString()) * 100 / Integer.parseInt(request.getAttribute("totalTasks").toString())) : 0 %>" 
                                aria-valuemin="0" aria-valuemax="100"></div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
        <div class="col-md-4">
            <div class="card border-0 shadow-sm h-100 hover-lift">
                <div class="card-body d-flex align-items-center p-4">
                    <div class="icon-box bg-success-soft rounded-circle p-3 me-3">
                        <i class="bi bi-check-circle text-success" style="font-size: 2rem;"></i>
                    </div>
                    <div>
                        <h3 class="fw-bold mb-0"><%= request.getAttribute("completedTasks") %></h3>
                        <p class="text-muted mb-0">Completed Tasks</p>
                    </div>
                    <div class="ms-auto">
                        <div class="progress" style="height: 40px; width: 40px;">
                            <div class="progress-bar bg-success" role="progressbar" 
                                style="width: <%= Integer.parseInt(request.getAttribute("totalTasks").toString()) > 0 ? 
                                    (Integer.parseInt(request.getAttribute("completedTasks").toString()) * 100 / Integer.parseInt(request.getAttribute("totalTasks").toString())) : 0 %>%" 
                                aria-valuenow="<%= Integer.parseInt(request.getAttribute("totalTasks").toString()) > 0 ? 
                                    (Integer.parseInt(request.getAttribute("completedTasks").toString()) * 100 / Integer.parseInt(request.getAttribute("totalTasks").toString())) : 0 %>" 
                                aria-valuemin="0" aria-valuemax="100"></div>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>

    <!-- Recent Tasks -->
    <div class="row">
        <div class="col-12">
            <div class="card border-0 shadow-sm rounded-lg overflow-hidden">
                <div class="card-header bg-white d-flex justify-content-between align-items-center py-3">
                    <h5 class="mb-0 fw-bold">
                        <i class="bi bi-clock-history me-2 text-primary"></i>
                        Recent Tasks
                    </h5>
                    <a href="<%= request.getContextPath() %>/tasks" class="btn btn-sm btn-outline-primary">
                        View All <i class="bi bi-arrow-right ms-1"></i>
                    </a>
                </div>
                <div class="card-body p-0">
                    <% if (request.getAttribute("recentTasks") != null && ((java.util.List)request.getAttribute("recentTasks")).size() > 0) { %>
                        <div class="table-responsive">
                            <table class="table table-hover align-middle mb-0">
                                <thead class="table-light">
                                    <tr>
                                        <th class="ps-3">Title</th>
                                        <th>Description</th>
                                        <th>Status</th>
                                        <th>Due Date</th>
                                        <th class="text-end pe-3">Actions</th>
                                    </tr>
                                </thead>
                                <tbody>
                                    <% 
                                    java.util.List<com.worknest.model.Task> recentTasks = (java.util.List<com.worknest.model.Task>)request.getAttribute("recentTasks");
                                    for (com.worknest.model.Task task : recentTasks) { 
                                    %>
                                        <tr>
                                            <td class="ps-3">
                                                <div class="d-flex align-items-center">
                                                    <div class="task-icon rounded-circle bg-light p-2 me-2">
                                                        <i class="bi bi-card-checklist text-primary"></i>
                                                    </div>
                                                    <span class="fw-medium"><%= task.getTitle() %></span>
                                                </div>
                                            </td>
                                            <td>
                                                <p class="text-muted mb-0 text-truncate" style="max-width: 200px;" title="<%= task.getDescription() %>">
                                                    <%= task.getDescription() != null && !task.getDescription().isEmpty() ? task.getDescription() : "<em class='text-muted'>No description</em>" %>
                                                </p>
                                            </td>
                                            <td>
                                                <span class="badge bg-<%= task.getStatus().toString().equals("COMPLETED") ? "success" : task.getStatus().toString().equals("IN_PROGRESS") ? "warning" : "secondary" %> rounded-pill px-3">
                                                    <%= task.getStatus() %>
                                                </span>
                                            </td>
                                            <td>
                                                <div class="d-flex align-items-center">
                                                    <i class="bi bi-calendar-event text-muted me-2"></i>
                                                    <span class="<%= task.isDelayed() ? "text-danger fw-medium" : "" %>">
                                                        <%= task.getDueDate() %>
                                                        <% if(task.isDelayed()) { %>
                                                            <i class="bi bi-exclamation-triangle-fill text-danger ms-1" title="Delayed"></i>
                                                        <% } %>
                                                    </span>
                                                </div>
                                            </td>
                                            <td class="text-end pe-3">
                                                <% if(task.getAssignees() != null && !task.getAssignees().isEmpty()) { %>
                                                <div class="assignees mb-2">
                                                    <div class="d-flex flex-wrap justify-content-end gap-1">
                                                        <% 
                                                        int displayLimit = 2;
                                                        int count = 0;
                                                        for(com.worknest.model.User assignee : task.getAssignees()) { 
                                                            if(count < displayLimit) {
                                                        %>
                                                            <span class="badge bg-info-soft text-info rounded-pill"><%= assignee.getUsername() %></span>
                                                        <% 
                                                            }
                                                            count++;
                                                        } 
                                                        if(count > displayLimit) {
                                                        %>
                                                            <span class="badge bg-light text-dark rounded-pill">+<%= count - displayLimit %> more</span>
                                                        <% } %>
                                                    </div>
                                                </div>
                                                <% } %>
                                                <a href="<%= request.getContextPath() %>/tasks" class="btn btn-sm btn-primary rounded-pill">
                                                    <i class="bi bi-eye"></i> View
                                                </a>
                                            </td>
                                        </tr>
                                    <% } %>
                                </tbody>
                            </table>
                        </div>
                    <% } else { %>
                        <div class="text-center py-5">
                            <div class="empty-state-container">
                                <div class="empty-state-icon bg-light rounded-circle p-4 mx-auto mb-3">
                                    <i class="bi bi-clipboard-check text-primary" style="font-size: 3rem;"></i>
                                </div>
                                <h5 class="fw-medium">No Tasks Yet</h5>
                                <p class="text-muted mb-4">You don't have any tasks assigned to you yet.</p>
                                <a href="<%= request.getContextPath() %>/tasks" class="btn btn-primary rounded-pill px-4">
                                    <i class="bi bi-list-task me-2"></i> View All Tasks
                                </a>
                            </div>
                        </div>
                            <% if ("ADMIN".equals(request.getAttribute("userRole"))) { %>
                                <a href="<%= request.getContextPath() %>/admin" class="btn btn-primary">
                                    <i class="bi bi-plus-circle me-2"></i>Create Tasks
                                </a>
                            <% } %>
                        </div>
                    <% } %>
                </div>
            </div>
        </div>
    </div>

    <!-- Quick Actions -->
    <div class="row mt-4">
        <div class="col-12">
            <div class="card border-0 shadow-sm">
                <div class="card-header bg-white">
                    <h5 class="mb-0">
                        <i class="bi bi-lightning me-2"></i>
                        Quick Actions
                    </h5>
                </div>
                <div class="card-body">
                    <div class="row g-3">
                        <div class="col-md-3">
                            <a href="<%= request.getContextPath() %>/tasks" class="btn btn-outline-primary w-100">
                                <i class="bi bi-list-task me-2"></i>View All Tasks
                            </a>
                        </div>
                        <% if ("ADMIN".equals(request.getAttribute("userRole"))) { %>
                            <div class="col-md-3">
                                <a href="<%= request.getContextPath() %>/admin" class="btn btn-outline-success w-100">
                                    <i class="bi bi-gear me-2"></i>Admin Panel
                                </a>
                            </div>
                        <% } %>
                        <div class="col-md-3">
                            <a href="<%= request.getContextPath() %>/logout" class="btn btn-outline-danger w-100">
                                <i class="bi bi-box-arrow-right me-2"></i>Logout
                            </a>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>
