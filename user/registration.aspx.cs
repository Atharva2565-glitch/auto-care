using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

public partial class user_registration : System.Web.UI.Page
{
    SqlConnection cn = new SqlConnection(ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString);
    SqlCommand cmd = new SqlCommand();

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            cn.Open();
            cmd.CommandText = "select count(Custid) from Customer";
            cmd.Connection = cn;
            int n = Convert.ToInt32(cmd.ExecuteScalar());
            if (n == 0)
            {
                txtid.Text = "1";
            }
            else
            {
                cmd.CommandText = "select max(Custid) from Customer";
                int y = Convert.ToInt32(cmd.ExecuteScalar());
                y++;
                txtid.Text = y.ToString();
            }
            cn.Close();
        }
    }

    protected void clear()
    {
        txtname.Text = "";
        txtaddress.Text = "";
        txtemail.Text = "";
        txtmobile.Text = "";
        txtpassword.Text = "";
    }

    protected void btnsumit_Click(object sender, EventArgs e)
    {
        cn.Open();
        cmd.Parameters.Clear();
        cmd.CommandText = "insert into Customer values(@Custid,@Name,@Address,@Mobile,@Email,@Password)";
        cmd.Parameters.AddWithValue("@Custid", Convert.ToInt32(txtid.Text));
        cmd.Parameters.AddWithValue("@Name", txtname.Text.Trim());
        cmd.Parameters.AddWithValue("@Address", txtaddress.Text.Trim());
        cmd.Parameters.AddWithValue("@Mobile", txtmobile.Text.Trim());
        cmd.Parameters.AddWithValue("@Email", txtemail.Text.Trim());
        cmd.Parameters.AddWithValue("@Password", txtpassword.Text);
        cmd.Connection = cn;
        cmd.ExecuteNonQuery();
        cn.Close();
        clear();
        ClientScript.RegisterStartupScript(Page.GetType(), "Save", "<script>alert('Submitted successfully...!!!')</script>");
    }

    protected void btncancel_Click(object sender, EventArgs e)
    {
        clear();
    }
}
