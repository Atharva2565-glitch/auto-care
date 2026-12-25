using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

public partial class customer_mybill : System.Web.UI.Page
{
    SqlConnection cn = new SqlConnection(ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString);
    SqlCommand cmd = new SqlCommand();
    SqlDataAdapter da = new SqlDataAdapter();
    DataTable dt = new DataTable();

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["user"] == null)
        {
            Response.Redirect("~/user/login.aspx");
        }
        if (!IsPostBack)
        {
            cn.Open();
            cmd.Parameters.Clear();
            // Bill only after payment: pickuprequest must have a matching Payment row (Payid = pickupid).
            cmd.CommandText = "SELECT p.pickupid, p.custname, p.servicecentername, p.pickupdate, p.total FROM pickuprequest p WHERE p.email=@Email AND p.pickupid IN (SELECT Payid FROM Payment) ORDER BY p.pickupid DESC";
            cmd.Parameters.AddWithValue("@Email", Session["user"].ToString());
            cmd.Connection = cn;
            da.SelectCommand = cmd;
            dt.Clear();
            da.Fill(dt);
            cn.Close();

            GridView1.DataSource = dt;
            GridView1.DataBind();

            if (dt.Rows.Count == 0)
            {
                lblmsg.Text = "No paid bills yet. Complete payment for a booking to see your bill here.";
                lblmsg.Visible = true;
            }
        }
    }
}
