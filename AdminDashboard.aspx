<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="AdminDashboard.aspx.cs" Inherits="LibraryManagementSystem.AdminDashboard" %>

<!DOCTYPE html>

<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title></title>
</head>
<body>
    <form id="form1" runat="server">
        <nav style="background:#c0392b; padding:15px; color:white; display:flex; justify-content:space-between; font-family:Arial;">
    <div style="font-size:20px; font-weight:bold;">Admin Panel - Library</div>
    <div>
        <a href="Home.aspx" style="color:white; margin-right:15px; text-decoration:none;">View Site</a>
        <a href="Logout.aspx" style="color:white; text-decoration:none;">Logout</a>
    </div>
</nav>

<div style="padding:30px; font-family: 'Segoe UI', sans-serif; display: flex; gap: 40px;">
    <div style="flex: 1; border: 1px solid #ddd; padding: 20px; border-radius: 8px; background: #f9f9f9;">
        <h3>Add New Book</h3>
        <asp:TextBox ID="txtTitle" runat="server" placeholder="Book Title" style="width:100%; margin-bottom:10px; padding:8px;"></asp:TextBox>
        <asp:TextBox ID="txtAuthor" runat="server" placeholder="Author" style="width:100%; margin-bottom:10px; padding:8px;"></asp:TextBox>
        <asp:DropDownList ID="ddlCategory" runat="server" style="width:100%; margin-bottom:10px; padding:8px;">
            <asp:ListItem>IT</asp:ListItem>
            <asp:ListItem>Science</asp:ListItem>
            <asp:ListItem>History</asp:ListItem>
            <asp:ListItem>Fiction</asp:ListItem>
        </asp:DropDownList>
        <asp:Button ID="btnAddBook" runat="server" Text="Add Book" OnClick="btnAddBook_Click" style="width:100%; padding:10px; background:#27ae60; color:white; border:none; cursor:pointer;" />
    </div>

    <div style="flex: 2;">
        <h3>Manage Inventory</h3>
        <asp:GridView ID="gvAdminBooks" runat="server" AutoGenerateColumns="False" DataKeyNames="BookID" OnRowDeleting="gvAdminBooks_RowDeleting" CssClass="table" Width="100%" HeaderStyle-BackColor="#2c3e50" HeaderStyle-ForeColor="White">
            <Columns>
                <asp:BoundField DataField="BookID" HeaderText="ID" />
                <asp:BoundField DataField="Title" HeaderText="Title" />
                <asp:BoundField DataField="Author" HeaderText="Author" />
                <asp:CommandField ShowDeleteButton="True" ButtonType="Button" ControlStyle-BackColor="#e74c3c" ControlStyle-ForeColor="White" />
            </Columns>
        </asp:GridView>
    </div>
</div>
    </form>
</body>
</html>


