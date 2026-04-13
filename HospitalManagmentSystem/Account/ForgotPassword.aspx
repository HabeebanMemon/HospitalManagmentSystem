<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="ForgotPassword.aspx.cs" Inherits="Account_ForgotPassword" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Forgot Password - City General Hospital</title>
    <link href="https://cdn.jsdelivr.net/npm/bootstrap@5.3.0/dist/css/bootstrap.min.css" rel="stylesheet"/>
    <style>
        body {
            background: linear-gradient(135deg, #1A5276, #148F77);
            min-height: 100vh;
            display: flex;
            align-items: center;
            justify-content: center;
        }
        .reset-card {
            width: 450px;
            border-radius: 16px;
            overflow: hidden;
            box-shadow: 0 20px 60px rgba(0,0,0,.3);
            background: white;
        }
        .reset-header {
            background: #1A5276;
            color: white;
            padding: 30px;
            text-align: center;
        }
        .reset-body {
            padding: 30px;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <div class="reset-card">
            <div class="reset-header">
                <h4>Forgot Password</h4>
                <p class="mb-0 small opacity-75">Reset your password</p>
            </div>
            <div class="reset-body">
                <asp:Label ID="lblMsg" runat="server" CssClass="alert alert-danger d-none" />
                
                <!-- Step 1: Enter Email -->
                <div class="mb-3">
                    <label class="form-label">Email Address</label>
                    <asp:TextBox ID="txtEmail" runat="server" CssClass="form-control" TextMode="Email" placeholder="Enter your registered email"/>
                </div>
                <div class="d-grid mb-3">
                    <asp:Button ID="btnGetQuestion" runat="server" Text="Get Security Question" CssClass="btn btn-primary" OnClick="btnGetQuestion_Click"/>
                </div>
                
                <!-- Step 2: Security Question -->
                <asp:Panel ID="pnlAnswer" runat="server" Visible="false">
                    <div class="mb-3">
                        <label class="form-label">Security Question</label>
                        <asp:Literal ID="litQuestion" runat="server" />
                    </div>
                    <div class="mb-3">
                        <label class="form-label">Your Answer</label>
                        <asp:TextBox ID="txtAnswer" runat="server" CssClass="form-control"/>
                    </div>
                    <div class="mb-3">
                        <label class="form-label">New Password</label>
                        <asp:TextBox ID="txtNewPwd" runat="server" CssClass="form-control" TextMode="Password"/>
                    </div>
                    <div class="d-grid">
                        <asp:Button ID="btnResetPwd" runat="server" Text="Reset Password" CssClass="btn btn-success" OnClick="btnResetPwd_Click"/>
                    </div>
                </asp:Panel>
                
                <div class="text-center mt-3">
                    <a href="PatientLogin.aspx">Back to Login</a>
                </div>
                
                <asp:HiddenField ID="hfPatientID" runat="server" />
            </div>
        </div>
    </form>
</body>
</html>