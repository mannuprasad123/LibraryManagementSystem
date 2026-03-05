<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="LibraryManagementSystem.Login" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div class="login-container" style="max-width: 400px; margin: 100px auto; padding: 20px; border: 1px solid #ddd; border-radius: 8px; font-family: Arial;">
    <h2 style="text-align:center;">Library Login</h2>
    <asp:TextBox ID="txtEmail" runat="server" placeholder="Email" CssClass="form-control" style="width:100%; margin-bottom:10px; padding:8px;"></asp:TextBox>
    <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" placeholder="Password" CssClass="form-control" style="width:100%; margin-bottom:10px; padding:8px;"></asp:TextBox>
    <asp:Button ID="btnLogin" runat="server" Text="Login" OnClick="btnLogin_Click" style="width:100%; padding:10px; background:#28a745; color:white; border:none; cursor:pointer;" />
    <p style="text-align:center;">New user? <a href="Register.aspx">Register here</a></p>
</div>
    </form>
</body>
</html>
