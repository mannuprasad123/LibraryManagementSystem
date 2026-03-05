<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Profile.aspx.cs" Inherits="LibraryManagementSystem.Profile" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>User Profile</title>
    <style>
        body { font-family: Arial, sans-serif; background-color: #f4f4f4; }
        .profile-container {
            max-width: 500px;
            margin: 50px auto;
            background: white;
            padding: 20px;
            border-radius: 8px;
            box-shadow: 0 0 10px rgba(0,0,0,0.1);
        }
        .info-row { margin-bottom: 15px; border-bottom: 1px solid #eee; padding-bottom: 5px; }
        .label-text { font-weight: bold; color: #555; width: 120px; display: inline-block; }
        .value-text { color: #333; }
        .header { text-align: center; color: #2c3e50; }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <nav style="background:#2c3e50; padding:15px; color:white; font-family:Arial;">
            <a href="Home.aspx" style="color:white; text-decoration:none;">← Back to Home</a>
        </nav>

        <div class="profile-container">
            <h2 class="header">My Profile</h2>
            <hr />
            <div class="info-row">
                <span class="label-text">Full Name:</span>
                <asp:Label ID="lblFullName" runat="server" CssClass="value-text"></asp:Label>
            </div>
            <div class="info-row">
                <span class="label-text">Email ID:</span>
                <asp:Label ID="lblEmail" runat="server" CssClass="value-text"></asp:Label>
            </div>
            <div class="info-row">
                <span class="label-text">User Role:</span>
                <asp:Label ID="lblRole" runat="server" CssClass="value-text" ForeColor="OrangeRed"></asp:Label>
            </div>
        </div>
    </form>
</body>
</html>