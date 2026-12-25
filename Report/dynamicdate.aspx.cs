using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using System.Configuration;
using System.Data;
using CrystalDecisions.CrystalReports.Engine;
using CrystalDecisions.Shared;
public partial class Report_Default : System.Web.UI.Page
{
    SqlConnection cn = new SqlConnection(ConfigurationManager.ConnectionStrings["ConnectionString"].ConnectionString);
    SqlCommand cmd = new SqlCommand();
    DataSet ds = new DataSet();
    DataTable dt = new DataTable();

    ReportDocument crpt = new ReportDocument();
    protected void Page_Load(object sender, EventArgs e)
    {

    }

    protected void btndate_Click(object sender, EventArgs e)
    {
        cn.Open();
        SqlDataAdapter da = new SqlDataAdapter("select * from Pickuprequest", cn);
        da.Fill(ds, "Pickuprequest");
        da.Fill(ds);
        crpt.Load(Server.MapPath("~/Report/PickuprequestReport.rpt"));
        crpt.SetDataSource(ds);
        CrystalReportViewer1.ReportSource = crpt;
        crpt.ExportToHttpResponse(ExportFormatType.PortableDocFormat, Response, false, "Pickuprequest");
        crpt.Refresh();
        cn.Close();
    }

    protected void btncitysearch_Click(object sender, EventArgs e)
    {
        cn.Open();
        SqlDataAdapter da = new SqlDataAdapter("select * from Pickuprequest", cn);
        da.Fill(ds, "Pickuprequest");
        da.Fill(ds);
        crpt.Load(Server.MapPath("~/Report/PickuprequestReport.rpt"));
        crpt.SetDataSource(ds);
        CrystalReportViewer1.ReportSource = crpt;
        crpt.ExportToHttpResponse(ExportFormatType.PortableDocFormat, Response, false, "Pickuprequest");
        crpt.Refresh();
        cn.Close();
    }
}