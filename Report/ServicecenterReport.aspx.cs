using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

public partial class Report_ServicecenterReport : System.Web.UI.Page
{
    SqlConnection cn = new SqlConnection(ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString);

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["admin"] == null) Response.Redirect("~/admin/Adminlogin.aspx");
        if (!IsPostBack)
        {
            BindData();
        }
    }

    private void BindData()
    {
        cn.Open();
        SqlDataAdapter da = new SqlDataAdapter("SELECT * FROM [Servicecenter]", cn);
        DataTable dt = new DataTable();
        da.Fill(dt);
        cn.Close();
        GridView1.DataSource = dt;
        GridView1.DataBind();
        if (dt.Rows.Count == 0)
        {
            lblmsg.Text = "No records found in the Servicecenter table yet.";
            lblmsg.Visible = true;
        }
    }
}