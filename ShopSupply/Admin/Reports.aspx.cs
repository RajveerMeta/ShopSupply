using System;
using System.Data;
using System.Text;
using System.Web.UI;

namespace ShopSupply.Admin
{
    public partial class Reports : Page
    {
        Admin_bl admin;
        DataSet ds;

        void startconn()
        {
            admin = new Admin_bl();
            admin.getcon();
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserId"] == null || Session["Role"] == null || Session["Role"].ToString().Trim().ToLower() != "admin")
            {
                Response.Redirect("~/Pages/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                fillcombo();
                filldata();
                fillgrid();
            }
        }

        void fillcombo()
        {
            startconn();

            ds = admin.selectReportCities();
            ddlReportArea.DataSource = ds;
            ddlReportArea.DataTextField = "City";
            ddlReportArea.DataValueField = "City";
            ddlReportArea.DataBind();

            ds = admin.selectReportCategories();
            ddlReportCategory.DataSource = ds;
            ddlReportCategory.DataTextField = "Category";
            ddlReportCategory.DataValueField = "Category";
            ddlReportCategory.DataBind();
        }

        void filldata()
        {
            startconn();
            litPendingShopBadge.Text = admin.selectPendingShopCount().ToString();

            ds = admin.selectTopRequestedItem();
            if (ds != null && ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
            {
                string itemName = ds.Tables[0].Rows[0]["ProductName"].ToString();
                int reqCount = Convert.ToInt32(ds.Tables[0].Rows[0]["ReqCount"]);
                int fulfilled = Convert.ToInt32(ds.Tables[0].Rows[0]["FulfilledCount"]);
                litTopItemName.Text = Server.HtmlEncode(itemName);
                litTopItemMeta.Text = reqCount + " Request(s) \u2022 " + fulfilled + " Fulfilled";
            }

            ds = admin.selectTopSupplyingShop();
            if (ds != null && ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
            {
                string shopName = ds.Tables[0].Rows[0]["ShopName"].ToString();
                decimal rating = Convert.ToDecimal(ds.Tables[0].Rows[0]["Rating"]);
                int fulfilled = Convert.ToInt32(ds.Tables[0].Rows[0]["FulfilledCount"]);
                litTopShopName.Text = Server.HtmlEncode(shopName);
                litTopShopMeta.Text = fulfilled + " Needs Fulfilled \u2022 " + rating.ToString("0.0") + " \u2605";
            }

            int avgMins = admin.selectAverageAcceptanceMinutes();
            litAvgAcceptTime.Text = avgMins + " Minutes";
            litAvgAcceptSub.Text = "Average across fulfilled requests";
        }

        void fillgrid()
        {
            int days = 30;
            int.TryParse(ddlReportRange.SelectedValue, out days);
            if (days <= 0) days = 30;

            string area = ddlReportArea.SelectedValue;
            string category = ddlReportCategory.SelectedValue;

            startconn();
            ds = admin.selectReportSummary(days, area, category);
            gvReportSummary.DataSource = ds;
            gvReportSummary.DataBind();
        }

        protected void ddlFilter_SelectedIndexChanged(object sender, EventArgs e)
        {
            fillgrid();
        }

        protected void btnExportCsv_Click(object sender, EventArgs e)
        {
            int days = 30;
            int.TryParse(ddlReportRange.SelectedValue, out days);
            if (days <= 0) days = 30;

            startconn();
            ds = admin.selectReportSummary(days, ddlReportArea.SelectedValue, ddlReportCategory.SelectedValue);

            var sb = new StringBuilder();
            sb.AppendLine("Item,Category,Area,Low-Stock Needs,Fulfilled,Avg Acceptance");
            if (ds != null && ds.Tables.Count > 0)
            {
                for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
                {
                    sb.AppendLine(string.Format("\"{0}\",\"{1}\",\"{2}\",{3},{4},\"{5}\"",
                        ds.Tables[0].Rows[i]["ItemName"].ToString().Replace("\"", "\"\""),
                        ds.Tables[0].Rows[i]["Category"].ToString().Replace("\"", "\"\""),
                        ds.Tables[0].Rows[i]["Area"].ToString().Replace("\"", "\"\""),
                        ds.Tables[0].Rows[i]["NeedsCount"],
                        ds.Tables[0].Rows[i]["FulfilledCount"],
                        ds.Tables[0].Rows[i]["AvgAcceptTime"].ToString().Replace("\"", "\"\"")));
                }
            }
            Response.Clear();
            Response.ContentType = "text/csv";
            Response.AddHeader("Content-Disposition", "attachment;filename=ShopSupply_Insights.csv");
            Response.Write(sb.ToString());
            Response.End();
        }
    }
}
