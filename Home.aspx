<%@ Page Language="C#" AutoEventWireup="true" CodeBehind="Home.aspx.cs" Inherits="LibraryManagementSystem.Home" %>

<!DOCTYPE html>
<html xmlns="http://www.w3.org/1999/xhtml">
<head runat="server">
    <title>Library Home</title>
    <style>
        /* Table Styling to replace ItemStyle Padding */
        .library-table {
            border-collapse: collapse;
            width: 100%;
            margin-top: 15px;
            text-align: left;
            border: 1px solid #ddd;
        }
        .library-table th {
            background-color: #34495e;
            color: white;
            padding: 12px; /* Yeh Padding ka kaam karega */
        }
        .library-table td {
            padding: 12px; /* Yeh cells mein padding dega */
            border-bottom: 1px solid #ddd;
        }
        .library-table tr:hover {
            background-color: #f2f2f2;
        }
    </style>
</head>
<body>
    <form id="form1" runat="server">
        <nav style="background:#2c3e50; padding:15px; color:white; display:flex; justify-content:space-between; font-family:Arial;">
            <div style="font-size:20px; font-weight:bold;">Library System</div>
            <div>
                <a href="Home.aspx" style="color:white; margin-right:15px; text-decoration:none;">Home</a>
                <a href="Logout.aspx" style="color:white; text-decoration:none;">Logout</a>
            </div>
        </nav>

        <div style="padding:30px; font-family: 'Segoe UI', sans-serif;">
            <h2 style="color:#333;">Welcome to the Library</h2>
            <hr />
            
            <h3 style="margin-top:20px;">Available Books</h3>
            
            <asp:GridView ID="gvBooks" runat="server" AutoGenerateColumns="False" 
                CssClass="library-table" GridLines="None">
                <Columns>
                    <asp:BoundField DataField="BookID" HeaderText="ID" />
                    <asp:BoundField DataField="Title" HeaderText="Book Title" />
                    <asp:BoundField DataField="Author" HeaderText="Author" />
                    <asp:BoundField DataField="Category" HeaderText="Category" />
                    <asp:TemplateField HeaderText="Status">
                        <ItemTemplate>
                            <span style='font-weight:bold; color:<%# Convert.ToBoolean(Eval("IsAvailable")) ? "green" : "red" %>;'>
                                <%# Convert.ToBoolean(Eval("IsAvailable")) ? "Available" : "Borrowed" %>
                            </span>
                        </ItemTemplate>
                    </asp:TemplateField>
                </Columns>
            </asp:GridView>
        </div>
    </form>
</body>
</html>