using System;
using System.Collections.Generic;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace LibraryManagementSystem
{
    
    public partial class AdminDashboard : System.Web.UI.Page
    {
        string connStr = ConfigurationManager.ConnectionStrings["LibraryDB"].ConnectionString;
        protected void Page_Load(object sender, EventArgs e)
        {
            // Security Check: Only Admin allowed
            if (Session["UserRole"] == null || Session["UserRole"].ToString() != "Admin")
            {
                Response.Redirect("Login.aspx");
            }

            if (!IsPostBack) { BindGrid(); }
        }

        private void BindGrid()
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                SqlDataAdapter sda = new SqlDataAdapter("SELECT * FROM Books", con);
                DataTable dt = new DataTable();
                sda.Fill(dt);
                gvAdminBooks.DataSource = dt;
                gvAdminBooks.DataBind();
            }
        }

        protected void btnAddBook_Click(object sender, EventArgs e)
        {
            using (SqlConnection con = new SqlConnection(connStr))
            {
                string query = "INSERT INTO Books (Title, Author, Category) VALUES (@Title, @Author, @Cat)";
                SqlCommand cmd = new SqlCommand(query, con);
                cmd.Parameters.AddWithValue("@Title", txtTitle.Text);
                cmd.Parameters.AddWithValue("@Author", txtAuthor.Text);
                cmd.Parameters.AddWithValue("@Cat", ddlCategory.SelectedValue);
                con.Open();
                cmd.ExecuteNonQuery();
                BindGrid(); // Refresh the list
            }
        }

        protected void gvAdminBooks_RowDeleting(object sender, System.Web.UI.WebControls.GridViewDeleteEventArgs e)
        {
            int bookId = Convert.ToInt32(gvAdminBooks.DataKeys[e.RowIndex].Value);
            using (SqlConnection con = new SqlConnection(connStr))
            {
                SqlCommand cmd = new SqlCommand("DELETE FROM Books WHERE BookID=@ID", con);
                cmd.Parameters.AddWithValue("@ID", bookId);
                con.Open();
                cmd.ExecuteNonQuery();
                BindGrid();
            }
        }
    }
}
