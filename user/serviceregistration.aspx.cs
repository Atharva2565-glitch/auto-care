using System;
using System.Configuration;
using System.Data.SqlClient;
using System.Web.UI;

public partial class user_serviceregistration : System.Web.UI.Page
{
    SqlConnection cn = new SqlConnection(ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString);
    SqlCommand cmd = new SqlCommand();

    protected void Page_Load(object sender, EventArgs e)
    {
        if (!IsPostBack)
        {
            cn.Open();
            cmd.CommandText = "select count(scid) from Servicecenter";
            cmd.Connection = cn;
            int n = Convert.ToInt32(cmd.ExecuteScalar());
            if (n == 0)
            {
                txtid.Text = "1";
            }
            else
            {
                cmd.CommandText = "select max(scid) from Servicecenter";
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
        txtpass.Text = "";
        txtmobile.Text = "";
        txtlocation.Text = "";
        txttime.Text = "";
        txttime2.Text = "";
        txtservice.Text = "";
        txtemail.Text = "";
        txtaddress.Text = "";
        Image3.ImageUrl = "";
    }

    protected void btnsubmit_Click(object sender, EventArgs e)
    {
        cn.Open();
        cmd.Parameters.Clear();
        cmd.CommandText = "insert into Servicecenter values(@Id,@Name,@Password,@Mobile,@Location,@Time,@Service,@Email,@Address,@Image)";
        cmd.Parameters.AddWithValue("@Id", Convert.ToInt32(txtid.Text));
        cmd.Parameters.AddWithValue("@Name", txtname.Text.Trim());
        cmd.Parameters.AddWithValue("@Password", txtpass.Text);
        cmd.Parameters.AddWithValue("@Mobile", txtmobile.Text.Trim());
        cmd.Parameters.AddWithValue("@Location", txtlocation.Text.Trim());
        cmd.Parameters.AddWithValue("@Time", txttime.Text.Trim());
        cmd.Parameters.AddWithValue("@Service", txtservice.Text.Trim());
        cmd.Parameters.AddWithValue("@Email", txtemail.Text.Trim());
        cmd.Parameters.AddWithValue("@Address", txtaddress.Text.Trim());
        cmd.Parameters.AddWithValue("@Image", Image3.ImageUrl);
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

    protected void btnupload_Click(object sender, EventArgs e)
    {
        if (FileUpload1.HasFile)
        {
            FileUpload1.SaveAs(Server.MapPath("~/images/" + FileUpload1.FileName));
            Image3.ImageUrl = "~/images/" + FileUpload1.FileName;
        }
        else
        {
            ClientScript.RegisterStartupScript(Page.GetType(), "Save", "<script>alert('upload the image first...!!!')</script>");
        }
    }
}
