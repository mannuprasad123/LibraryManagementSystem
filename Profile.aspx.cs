using System;
using System.Data.SqlClient;
using System.Configuration;

namespace LibraryManagementSystem
{
    public partial class Profile : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["LibraryDB"].ConnectionString;

        protected void Page_Load(object sender, EventArgs e)
        {
            // Security Check
            if (Session["UserEmail"] == null)
            {
                Response.Redirect("Login.aspx");
            }

            if (!IsPostBack)
            {
                LoadUserDetails();
            }
        }

        private void LoadUserDetails()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                // Query to get user info based on session email
                string query = "SELECT FullName, Email, Role FROM Users WHERE Email = @Email";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Email", Session["UserEmail"].ToString());

                con.Open();
                SqlDataReader dr = cmd.ExecuteReader();
                if (dr.Read())
                {
                    lblFullName.Text = dr["FullName"].ToString();
                    lblEmail.Text = dr["Email"].ToString();
                    lblRole.Text = dr["Role"].ToString();
                }
                con.Close();
            }
        }
    }
}
