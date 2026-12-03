using System;
using System.Collections.Generic;
using System.Text;
using System.Web.UI;

namespace ShopSupply.Admin
{
    public partial class Reports : Page
    {
        public class ReportRow
        {
            public string ItemName { get; set; }
            public string Category { get; set; }
            public string Area { get; set; }
            public int NeedsCount { get; set; }
            public int FulfilledCount { get; set; }
            public string AvgAcceptTime { get; set; }
        }

        protected void Page_Init(object sender, EventArgs e)
        {
            if (Session["UserId"] == null)
            {
                Session["UserId"] = "admin_01";
                Session["ShopName"] = "ShopSupply Admin";
                Session["OwnerName"] = "Platform Admin";
            }
            if (Session["Role"] == null)
            {
                Session["Role"] = "Admin";
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                gvReportSummary.DataSource = GetRows();
                gvReportSummary.DataBind();
            }
        }

        private List<ReportRow> GetRows()
        {
            return new List<ReportRow>
            {
                new ReportRow { ItemName = "28mm Bottle Caps", Category = "Packaging / Caps", Area = "Indiranagar", NeedsCount = 142, FulfilledCount = 139, AvgAcceptTime = "12 mins" },
                new ReportRow { ItemName = "500ml PET Bottles", Category = "Packaging / Caps", Area = "HSR Layout", NeedsCount = 86, FulfilledCount = 82, AvgAcceptTime = "16 mins" },
                new ReportRow { ItemName = "Packaged Drinking Water", Category = "Beverages", Area = "Koramangala", NeedsCount = 64, FulfilledCount = 62, AvgAcceptTime = "14 mins" },
                new ReportRow { ItemName = "Premium Basmati Rice", Category = "Grocery & Staples", Area = "Jayanagar", NeedsCount = 51, FulfilledCount = 49, AvgAcceptTime = "18 mins" }
            };
        }

        protected void btnExportCsv_Click(object sender, EventArgs e)
        {
            var sb = new StringBuilder();
            sb.AppendLine("Item,Category,Area,Low-Stock Needs,Fulfilled,Avg Acceptance");
            foreach (var r in GetRows())
            {
                sb.AppendLine(string.Format("\"{0}\",\"{1}\",\"{2}\",{3},{4},\"{5}\"",
                    r.ItemName, r.Category, r.Area, r.NeedsCount, r.FulfilledCount, r.AvgAcceptTime));
            }
            Response.Clear();
            Response.ContentType = "text/csv";
            Response.AddHeader("Content-Disposition", "attachment;filename=ShopSupply_Insights.csv");
            Response.Write(sb.ToString());
            Response.End();
        }
    }
}
