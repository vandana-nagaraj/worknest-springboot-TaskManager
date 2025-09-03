<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.worknest.model.User" %>
<%@ page import="com.worknest.model.UserRole" %>
<%
    User user = (User) request.getAttribute("user");
    String errorMessage = (String) request.getAttribute("errorMessage");
    String successMessage = (String) request.getAttribute("successMessage");
%>

<div class="row">
    <div class="col-lg-4 mb-4">
        <!-- Profile Card -->
        <div class="card border-0 shadow-sm">
            <div class="card-header bg-gradient-primary text-white">
                <h5 class="mb-0"><i class="bi bi-person-circle me-2"></i>Profile Information</h5>
            </div>
            <div class="card-body">
                <div class="text-center mb-4">
                    <div class="avatar-lg bg-primary-soft text-primary rounded-circle mx-auto mb-3 d-flex align-items-center justify-content-center">
                        <i class="bi bi-person-fill" style="font-size: 2.5rem;"></i>
                    </div>
                    <h4 class="mb-0"><%= user.getUsername() %></h4>
                    <p class="text-muted">
                        <span class="badge bg-<%= user.getRole() == UserRole.ADMIN ? "danger" : "secondary" %> mt-2">
                            <%= user.getRole() %>
                        </span>
                    </p>
                </div>
                
                <div class="border-top pt-3">
                    <div class="row">
                        <div class="col-6 mb-3">
                            <h6 class="text-muted mb-1 small">Username</h6>
                            <p class="mb-0 fw-medium"><%= user.getUsername() %></p>
                        </div>
                        <div class="col-6 mb-3">
                            <h6 class="text-muted mb-1 small">User ID</h6>
                            <p class="mb-0 fw-medium">#<%= user.getId() %></p>
                        </div>
                        <div class="col-6 mb-3">
                            <h6 class="text-muted mb-1 small">Role</h6>
                            <p class="mb-0 fw-medium"><%= user.getRole() %></p>
                        </div>
                        <div class="col-6 mb-3">
                            <h6 class="text-muted mb-1 small">Tasks Assigned</h6>
                            <p class="mb-0 fw-medium"><%= user.getAssignedTasks().size() %></p>
                        </div>
                    </div>
                </div>
            </div>
        </div>
    </div>
    
    <div class="col-lg-8">
        <!-- Password Change Card -->
        <div class="card border-0 shadow-sm mb-4">
            <div class="card-header bg-gradient-primary text-white">
                <h5 class="mb-0"><i class="bi bi-shield-lock me-2"></i>Change Password</h5>
            </div>
            <div class="card-body">
                <% if (errorMessage != null) { %>
                    <div class="alert alert-danger alert-dismissible fade show" role="alert">
                        <i class="bi bi-exclamation-triangle-fill me-2"></i><%= errorMessage %>
                        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>
                <% } %>
                
                <% if (successMessage != null) { %>
                    <div class="alert alert-success alert-dismissible fade show" role="alert">
                        <i class="bi bi-check-circle-fill me-2"></i><%= successMessage %>
                        <button type="button" class="btn-close" data-bs-dismiss="alert" aria-label="Close"></button>
                    </div>
                <% } %>
                
                <form method="post" action="<%= request.getContextPath() %>/profile/update">
                    <input type="hidden" name="_csrf" value="<%= request.getAttribute("_csrf") %>" />
                    <div class="mb-3">
                        <label for="currentPassword" class="form-label">Current Password</label>
                        <div class="input-group">
                            <span class="input-group-text bg-light border-end-0"><i class="bi bi-key"></i></span>
                            <input type="password" class="form-control border-start-0" id="currentPassword" name="currentPassword" required>
                        </div>
                    </div>
                    
                    <div class="mb-3">
                        <label for="newPassword" class="form-label">New Password</label>
                        <div class="input-group">
                            <span class="input-group-text bg-light border-end-0"><i class="bi bi-lock"></i></span>
                            <input type="password" class="form-control border-start-0" id="newPassword" name="newPassword" required>
                        </div>
                    </div>
                    
                    <div class="mb-3">
                        <label for="confirmPassword" class="form-label">Confirm New Password</label>
                        <div class="input-group">
                            <span class="input-group-text bg-light border-end-0"><i class="bi bi-lock-fill"></i></span>
                            <input type="password" class="form-control border-start-0" id="confirmPassword" name="confirmPassword" required>
                        </div>
                    </div>
                    
                    <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                        <button type="submit" class="btn btn-primary">
                            <i class="bi bi-check-circle me-2"></i>Update Password
                        </button>
                    </div>
                </form>
            </div>
        </div>
        
        <!-- Account Activity Card -->
        <div class="card border-0 shadow-sm">
            <div class="card-header bg-gradient-primary text-white">
                <h5 class="mb-0"><i class="bi bi-activity me-2"></i>Account Activity</h5>
            </div>
            <div class="card-body">
                <div class="d-flex align-items-center justify-content-center py-4">
                    <div class="text-center">
                        <div class="mb-3">
                            <i class="bi bi-bar-chart-line text-primary" style="font-size: 3rem;"></i>
                        </div>
                        <h5>Activity tracking coming soon!</h5>
                        <p class="text-muted mb-0">We're working on adding detailed activity tracking to your profile.</p>
                    </div>
                </div>
            </div>
        </div>
    </div>
</div>