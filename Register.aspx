<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Register.aspx.cs" Inherits="LibraryManagementSystem.Register" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <div class="register-container" style="max-width: 450px; margin: 50px auto; padding: 30px; border: 1px solid #ddd; border-radius: 10px; font-family: 'Segoe UI', sans-serif; box-shadow: 0 4px 8px rgba(0,0,0,0.1);">
    <h2 style="text-align:center; color:#333;">Create Your Account</h2>
    
    <asp:TextBox ID="txtFullName" runat="server" placeholder="Full Name" CssClass="form-control" style="width:100%; margin-bottom:15px; padding:10px; border:1px solid #ccc;"></asp:TextBox>
    
    <asp:TextBox ID="txtEmail" runat="server" placeholder="Email Address" CssClass="form-control" style="width:100%; margin-bottom:15px; padding:10px; border:1px solid #ccc;"></asp:TextBox>
    
    <asp:TextBox ID="txtPassword" runat="server" TextMode="Password" placeholder="Password" CssClass="form-control" style="width:100%; margin-bottom:15px; padding:10px; border:1px solid #ccc;"></asp:TextBox>
    
    <asp:Button ID="btnRegister" runat="server" Text="Register" OnClick="btnRegister_Click" style="width:100%; padding:12px; background:#007bff; color:white; border:none; border-radius:5px; cursor:pointer; font-size:16px;" />
    
    <p style="text-align:center; margin-top:15px;">Already have an account? <a href="Login.aspx" style="color:#007bff;">Login here</a></p>
</div>
<div style="margin-bottom:15px;">
    <label>Register As:</label>
    <asp:DropDownList ID="ddlRole" runat="server" style="width:100%; padding:8px;">
        <asp:ListItem Value="User">Standard User</asp:ListItem>
        <asp:ListItem Value="Admin">Librarian / Admin</asp:ListItem>
    </asp:DropDownList>
</div>
    </form>
</body>
</html>
