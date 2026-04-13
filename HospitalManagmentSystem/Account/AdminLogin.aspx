<%@ Page Title="Admin Login" Language="C#" AutoEventWireup="true"
    CodeFile="AdminLogin.aspx.cs" Inherits="Account_AdminLogin" %>

<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8"/>
    <meta name="viewport" content="width=device-width, initial-scale=1"/>
    <title>Staff Login - Hospital</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <link href="https://cdnjs.cloudflare.com/ajax/libs/font-awesome/6.4.0/css/all.min.css" rel="stylesheet"/>
    <style>
        body {
            background: linear-gradient(135deg, #1A5276, #148F77);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .login-card {
            width: 420px;
            border-radius: 16px;
            overflow: hidden;
            box-shadow: 0 20px 60px rgba(0,0,0,.3);
        }
        .login-header {
            background: #1A5276;
            color: #fff;
            padding: 30px;
            text-align: center;
        }
        .login-header i { font-size: 3rem; margin-bottom: 10px; }
        .role-btn {
            cursor: pointer;
            border: 2px solid #dee2e6;
            border-radius: 8px;
            padding: 12px;
            text-align: center;
            transition: .2s;
        }
        .role-btn.active, .role-btn:hover {
            border-color: #1A5276;
            background: #D6EAF8;
        }
    </style>
</head>
<body>
    <!-- ADD THE FORM TAG HERE -->
    <form id="form1" runat="server">
    
        <div class="login-card">
            <div class="login-header">
                <i class="fas fa-hospital-alt d-block"></i>
                <h4 class="mb-0 fw-bold">Staff Login</h4>
                <p class="mb-0 small opacity-75">City General Hospital</p>
            </div>

            <div class="card-body p-4 bg-white">

                <!-- Role Selection -->
                <p class="fw-semibold text-muted mb-2">Login as:</p>
                <div class="row g-2 mb-3">
                    <div class="col-6">
                        <div class="role-btn active" onclick="setRole('Admin', this)">
                            <i class="fas fa-user-shield text-primary d-block mb-1"></i>Admin
                        </div>
                    </div>
                    <div class="col-6">
                        <div class="role-btn" onclick="setRole('Doctor', this)">
                            <i class="fas fa-user-md text-success d-block mb-1"></i>Doctor
                        </div>
                    </div>
                </div>

                <asp:HiddenField ID="hfRole" runat="server" Value="Admin"/>

                <asp:Label ID="lblMsg" runat="server"
                    CssClass="alert alert-danger d-none mb-3"
                    EnableViewState="false"/>

                <div class="mb-3">
                    <label class="form-label fw-semibold">Username</label>
                    <div class="input-group">
                        <span class="input-group-text"><i class="fas fa-user"></i></span>
                        <asp:TextBox ID="txtUsername" runat="server"
                            CssClass="form-control" placeholder="Enter username"/>
                    </div>
                </div>

                <div class="mb-4">
                    <label class="form-label fw-semibold">Password</label>
                    <div class="input-group">
                        <span class="input-group-text"><i class="fas fa-lock"></i></span>
                        <asp:TextBox ID="txtPassword" runat="server"
                            CssClass="form-control" TextMode="Password"
                            placeholder="Enter password"/>
                    </div>
                </div>

                <div class="d-grid">
                    <asp:Button ID="btnLogin" runat="server" Text="Login"
                        CssClass="btn btn-primary btn-lg" OnClick="btnLogin_Click"/>
                </div>

                <div class="text-center mt-3">
                    <a href="PatientLogin.aspx" class="text-decoration-none small">
                        <i class="fas fa-arrow-left me-1"></i>Back to Patient Login
                    </a>
                </div>

            </div>
        </div>
        
    </form>
    <!-- END OF FORM TAG -->

    <script>
        function setRole(role, el) {
            document.querySelectorAll('.role-btn').forEach(function (b) {
                b.classList.remove('active');
            });
            el.classList.add('active');
            document.getElementById('<%= hfRole.ClientID %>').value = role;
        }
    </script>
</body>
</html>