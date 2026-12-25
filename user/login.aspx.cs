using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

public partial class user_login : System.Web.UI.Page
{
    SqlConnection cn = new SqlConnection(ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString);
    SqlCommand cmd = new SqlCommand();
    SqlDataAdapter da = new SqlDataAdapter();
    DataTable dt = new DataTable();

    protected void Page_Load(object sender, EventArgs e)
    {
    }

    protected void clear()
    {
        txtname.Text = "";
        txtpassword.Text = "";
    }

    protected void btnlogin_Click1(object sender, EventArgs e)
    {
        cn.Open();
        // Parameterized query: user input is never joined into the SQL text.
        cmd.CommandText = "select * from Customer where Email=@Email and Password=@Password";
        cmd.Parameters.AddWithValue("@Email", txtname.Text.Trim());
        cmd.Parameters.AddWithValue("@Password", txtpassword.Text);
        cmd.Connection = cn;
        da.SelectCommand = cmd;
        dt.Clear();
        da.Fill(dt);
        cn.Close();

        if (dt.Rows.Count > 0)
        {
            Session["user"] = txtname.Text.Trim();
            Response.Redirect("~/customer/home.aspx");
        }
        else
        {
            ClientScript.RegisterStartupScript(Page.GetType(), "Save", "<script>alert('Login failed...!!!')</script>");
        }
        clear();
    }

    protected void btncancel_Click(object sender, EventArgs e)
    {
        clear();
    }
}
