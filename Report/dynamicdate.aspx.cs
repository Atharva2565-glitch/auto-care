using System;
using System.Configuration;
using System.Data;
using System.Data.SqlClient;
using System.Web.UI;

public partial class Report_Default : System.Web.UI.Page
{
    SqlConnection cn = new SqlConnection(ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString);
    SqlCommand cmd = new SqlCommand();
    SqlDataAdapter da = new SqlDataAdapter();
    DataTable dt = new DataTable();

    protected void Page_Load(object sender, EventArgs e)
    {
        if (Session["admin"] == null) Response.Redirect("~/admin/Adminlogin.aspx");
        if (!IsPostBack)
        {
            BindGrid("SELECT * FROM Pickuprequest", null);
        }
    }

    private void BindGrid(string query, SqlParameter[] pars)
    {
        cn.Open();
        cmd.Parameters.Clear();
        cmd.CommandText = query;
        if (pars != null)
        {
            foreach (SqlParameter p in pars) cmd.Parameters.Add(p);
        }
        cmd.Connection = cn;
        da.SelectCommand = cmd;
        dt.Clear();
        da.Fill(dt);
        cn.Close();
        GridView1.DataSource = dt;
        GridView1.DataBind();
        lblmsg.Visible = dt.Rows.Count == 0;
        if (dt.Rows.Count == 0) lblmsg.Text = "No pickup records found for this selection.";
    }

    protected void btndate_Click(object sender, EventArgs e)
    {
        if (txtfrom.Text.Trim() == "" || TextBox3.Text.Trim() == "")
        {
            BindGrid("SELECT * FROM Pickuprequest", null);
            lblmsg.Text = "Select both From and To dates (showing all records).";
            lblmsg.Visible = true;
            return;
        }
        try
        {
            // pickupdate is stored as a long date string e.g. "Saturday, December 26, 2026":
            // take the part after the first comma ("December 26, 2026") and convert it.
            string query = "SELECT * FROM Pickuprequest WHERE CONVERT(datetime, SUBSTRING(pickupdate, CHARINDEX(',', pickupdate) + 2, 30)) BETWEEN @From AND @To";
            SqlParameter[] pars = new SqlParameter[] {
                new SqlParameter("@From", txtfrom.Text.Trim()),
                new SqlParameter("@To", TextBox3.Text.Trim())
            };
            BindGrid(query, pars);
        }
        catch
        {
            BindGrid("SELECT * FROM Pickuprequest", null);
            lblmsg.Text = "Date search could not parse stored pickup dates. Showing all records.";
            lblmsg.Visible = true;
        }
    }

    protected void btncitysearch_Click(object sender, EventArgs e)
    {
        SqlParameter[] pars = new SqlParameter[] { new SqlParameter("@Addr", DropDownList1.SelectedValue) };
        BindGrid("SELECT * FROM Pickuprequest WHERE address=@Addr", pars);
    }
}
