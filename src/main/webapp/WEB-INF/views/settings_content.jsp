<%@ page contentType="text/html;charset=UTF-8" language="java" %>
<%@ page import="com.worknest.model.User" %>
<%
    User user = (User) request.getAttribute("user");
    String errorMessage = (String) request.getAttribute("errorMessage");
    String successMessage = (String) request.getAttribute("successMessage");
    Boolean darkMode = (Boolean) session.getAttribute("darkMode");
    if (darkMode == null) darkMode = false;
%>

<div class="row">
    <div class="col-lg-3 mb-4">
        <!-- Settings Navigation -->
        <div class="card border-0 shadow-sm">
            <div class="card-header bg-gradient-primary text-white">
                <h5 class="mb-0"><i class="bi bi-gear me-2"></i>Settings</h5>
            </div>
            <div class="card-body p-0">
                <div class="list-group list-group-flush rounded-0">
                    <a href="#appearance" class="list-group-item list-group-item-action active d-flex align-items-center">
                        <i class="bi bi-palette me-3"></i>Appearance
                    </a>
                    <a href="#notifications" class="list-group-item list-group-item-action d-flex align-items-center">
                        <i class="bi bi-bell me-3"></i>Notifications
                    </a>
                    <a href="#privacy" class="list-group-item list-group-item-action d-flex align-items-center">
                        <i class="bi bi-shield-lock me-3"></i>Privacy
                    </a>
                </div>
            </div>
        </div>
    </div>
    
    <div class="col-lg-9">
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
        
        <!-- Appearance Settings -->
        <div id="appearance" class="card border-0 shadow-sm mb-4">
            <div class="card-header bg-gradient-primary text-white">
                <h5 class="mb-0"><i class="bi bi-palette me-2"></i>Appearance Settings</h5>
            </div>
            <div class="card-body">
                <form method="post" action="<%= request.getContextPath() %>/settings/update">
                    <div class="mb-4">
                        <label class="form-label fw-medium">Theme Preference</label>
                        <div class="d-flex">
                            <div class="form-check form-switch">
                                <input class="form-check-input" type="checkbox" id="darkMode" name="darkMode" <%= darkMode ? "checked" : "" %>>
                                <label class="form-check-label" for="darkMode">
                                    Dark Mode <small class="text-muted">(Coming Soon)</small>
                                </label>
                            </div>
                        </div>
                    </div>
                    
                    <div class="mb-4">
                        <label class="form-label fw-medium">Color Scheme</label>
                        <div class="d-flex gap-2 mb-2">
                            <div class="color-option active" style="background: linear-gradient(45deg, #4e73df, #224abe); width: 30px; height: 30px; border-radius: 50%; cursor: pointer;"></div>
                            <div class="color-option" style="background: linear-gradient(45deg, #1cc88a, #169a6b); width: 30px; height: 30px; border-radius: 50%; cursor: pointer;"></div>
                            <div class="color-option" style="background: linear-gradient(45deg, #f6c23e, #dda20a); width: 30px; height: 30px; border-radius: 50%; cursor: pointer;"></div>
                            <div class="color-option" style="background: linear-gradient(45deg, #e74a3b, #be2617); width: 30px; height: 30px; border-radius: 50%; cursor: pointer;"></div>
                        </div>
                        <small class="text-muted">Color scheme selection coming soon</small>
                    </div>
                    
                    <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                        <button type="submit" class="btn btn-primary">
                            <i class="bi bi-save me-2"></i>Save Appearance Settings
                        </button>
                    </div>
                </form>
            </div>
        </div>
        
        <!-- Notification Settings -->
        <div id="notifications" class="card border-0 shadow-sm mb-4">
            <div class="card-header bg-gradient-primary text-white">
                <h5 class="mb-0"><i class="bi bi-bell me-2"></i>Notification Settings</h5>
            </div>
            <div class="card-body">
                <div class="mb-4">
                    <label class="form-label fw-medium">Email Notifications</label>
                    <div class="form-check form-switch mb-2">
                        <input class="form-check-input" type="checkbox" id="emailTaskAssigned" checked disabled>
                        <label class="form-check-label" for="emailTaskAssigned">
                            When a task is assigned to me
                        </label>
                    </div>
                    <div class="form-check form-switch mb-2">
                        <input class="form-check-input" type="checkbox" id="emailTaskUpdated" checked disabled>
                        <label class="form-check-label" for="emailTaskUpdated">
                            When a task I'm assigned to is updated
                        </label>
                    </div>
                    <div class="form-check form-switch">
                        <input class="form-check-input" type="checkbox" id="emailTaskComment" checked disabled>
                        <label class="form-check-label" for="emailTaskComment">
                            When someone comments on my task
                        </label>
                    </div>
                    <small class="text-muted d-block mt-2">Email notification settings coming soon</small>
                </div>
                
                <div class="mb-4">
                    <label class="form-label fw-medium">In-App Notifications</label>
                    <div class="form-check form-switch mb-2">
                        <input class="form-check-input" type="checkbox" id="appTaskAssigned" checked disabled>
                        <label class="form-check-label" for="appTaskAssigned">
                            When a task is assigned to me
                        </label>
                    </div>
                    <div class="form-check form-switch mb-2">
                        <input class="form-check-input" type="checkbox" id="appTaskUpdated" checked disabled>
                        <label class="form-check-label" for="appTaskUpdated">
                            When a task I'm assigned to is updated
                        </label>
                    </div>
                    <div class="form-check form-switch">
                        <input class="form-check-input" type="checkbox" id="appTaskComment" checked disabled>
                        <label class="form-check-label" for="appTaskComment">
                            When someone comments on my task
                        </label>
                    </div>
                    <small class="text-muted d-block mt-2">In-app notification settings coming soon</small>
                </div>
                
                <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                    <button type="button" class="btn btn-primary" disabled>
                        <i class="bi bi-save me-2"></i>Save Notification Settings
                    </button>
                </div>
            </div>
        </div>
        
        <!-- Privacy Settings -->
        <div id="privacy" class="card border-0 shadow-sm">
            <div class="card-header bg-gradient-primary text-white">
                <h5 class="mb-0"><i class="bi bi-shield-lock me-2"></i>Privacy Settings</h5>
            </div>
            <div class="card-body">
                <div class="mb-4">
                    <label class="form-label fw-medium">Activity Visibility</label>
                    <div class="form-check mb-2">
                        <input class="form-check-input" type="radio" name="activityVisibility" id="activityAll" checked disabled>
                        <label class="form-check-label" for="activityAll">
                            Show my activity to all team members
                        </label>
                    </div>
                    <div class="form-check mb-2">
                        <input class="form-check-input" type="radio" name="activityVisibility" id="activityAdmin" disabled>
                        <label class="form-check-label" for="activityAdmin">
                            Show my activity to admins only
                        </label>
                    </div>
                    <div class="form-check">
                        <input class="form-check-input" type="radio" name="activityVisibility" id="activityNone" disabled>
                        <label class="form-check-label" for="activityNone">
                            Don't show my activity
                        </label>
                    </div>
                    <small class="text-muted d-block mt-2">Privacy settings coming soon</small>
                </div>
                
                <div class="d-grid gap-2 d-md-flex justify-content-md-end">
                    <button type="button" class="btn btn-primary" disabled>
                        <i class="bi bi-save me-2"></i>Save Privacy Settings
                    </button>
                </div>
            </div>
        </div>
    </div>
</div>

<script>
    // Smooth scroll to sections
    document.querySelectorAll('.list-group-item').forEach(item => {
        item.addEventListener('click', function(e) {
            e.preventDefault();
            const targetId = this.getAttribute('href');
            const targetElement = document.querySelector(targetId);
            
            // Remove active class from all items
            document.querySelectorAll('.list-group-item').forEach(i => {
                i.classList.remove('active');
            });
            
            // Add active class to clicked item
            this.classList.add('active');
            
            // Scroll to target section
            if (targetElement) {
                window.scrollTo({
                    top: targetElement.offsetTop - 20,
                    behavior: 'smooth'
                });
            }
        });
    });
</script>