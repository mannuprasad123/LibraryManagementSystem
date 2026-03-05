using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace LibraryManagementSystem
{
    public partial class Logout : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            // 1. Session clear karein
            Session.Clear();

            // 2. Session ko destroy karein
            Session.Abandon();

            // 3. Authentication cookies ko remove karein (Security ke liye)
            Response.Cookies.Add(new HttpCookie("ASP.NET_SessionId", ""));

            // 4. Login page par redirect karein
            Response.Redirect("Login.aspx");
        }
    }
}