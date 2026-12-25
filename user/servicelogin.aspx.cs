using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

public partial class user_servicelogin : System.Web.UI.Page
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
        txtpass.Text = "";
    }

    protected void Button1_Click(object sender, EventArgs e)
    {
        cn.Open();
        cmd.CommandText = "select * from Servicecenter where sname=@Name and spassword=@Password";
        cmd.Parameters.AddWithValue("@Name", txtname.Text.Trim());
        cmd.Parameters.AddWithValue("@Password", txtpass.Text);
        cmd.Connection = cn;
        da.SelectCommand = cmd;
        dt.Clear();
        da.Fill(dt);
        cn.Close();

        if (dt.Rows.Count > 0)
        {
            Session["user"] = txtname.Text.Trim();
            Response.Redirect("~/service center/home.aspx");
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
