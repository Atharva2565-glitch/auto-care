using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

public partial class user_mergelogin : System.Web.UI.Page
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
        txtname1.Text = "";
        txtpass.Text = "";
    }

    // Left box: Customer Login (Name + Password, as shown on this page).
    protected void btnlogin_Click(object sender, EventArgs e)
    {
        cn.Open();
        cmd.CommandText = "select * from Customer where Name=@Name and Password=@Password";
        cmd.Parameters.AddWithValue("@Name", txtname.Text.Trim());
        cmd.Parameters.AddWithValue("@Password", txtpassword.Text);
        cmd.Connection = cn;
        da.SelectCommand = cmd;
        dt.Clear();
        da.Fill(dt);
        if (dt.Rows.Count > 0)
        {
            // Customer pages expect Session["user"] to hold the Email.
            Session["user"] = dt.Rows[0]["Email"].ToString();
            cn.Close();
            clear();
            Response.Redirect("~/customer/home.aspx");
        }
        cn.Close();
        ClientScript.RegisterStartupScript(Page.GetType(), "Save", "<script>alert('Login failed...!!!')</script>");
        clear();
    }

    // Right box: Service Center Login (checked against Servicecenter table).
    protected void btnslogin_Click(object sender, EventArgs e)
    {
        cn.Open();
        cmd.CommandText = "select * from Servicecenter where sname=@Name and spassword=@Password";
        cmd.Parameters.AddWithValue("@Name", txtname1.Text.Trim());
        cmd.Parameters.AddWithValue("@Password", txtpass.Text);
        cmd.Connection = cn;
        da.SelectCommand = cmd;
        dt.Clear();
        da.Fill(dt);
        if (dt.Rows.Count > 0)
        {
            Session["user"] = txtname1.Text.Trim();
            cn.Close();
            clear();
            Response.Redirect("~/service center/home.aspx");
        }
        cn.Close();
        ClientScript.RegisterStartupScript(Page.GetType(), "Save", "<script>alert('Login failed...!!!')</script>");
        clear();
    }

    protected void btncancel_Click(object sender, EventArgs e)
    {
        clear();
    }

    protected void Button4_Click(object sender, EventArgs e)
    {
        clear();
    }
}
