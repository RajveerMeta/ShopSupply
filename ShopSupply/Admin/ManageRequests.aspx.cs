using System;
using System.Collections.Generic;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ShopSupply.Admin
{
    public partial class ManageRequests : Page
    {
        [Serializable]
        public class AdminRequestRecord
        {
            public string RequestId { get; set; }
            public string RequestingShop { get; set; }
            public string SupplyingShop { get; set; }
            public string ItemQty { get; set; }
            public string FilterKey { get; set; }
            public string StatusClass { get; set; }
            public string StatusText { get; set; }
            public string UpdatedAt { get; set; }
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
                BindRequests();
            }
        }

        private List<AdminRequestRecord> GetInitialRequests()
        {
            return new List<AdminRequestRecord>
            {
                new AdminRequestRecord { RequestId = "REQ-1045", RequestingShop = "Kaveri Supermarket", SupplyingShop = "Shop B Packaging", ItemQty = "28mm Bottle Caps • 15 Caps", FilterKey = "progress", StatusClass = "active", StatusText = "Accepted", UpdatedAt = "12 mins ago" },
                new AdminRequestRecord { RequestId = "REQ-1044", RequestingShop = "FreshJuice Corner", SupplyingShop = "Awaiting Match", ItemQty = "500ml PET Bottles • 50 Units", FilterKey = "pending", StatusClass = "pending", StatusText = "Pending Acceptance", UpdatedAt = "40 mins ago" },
                new AdminRequestRecord { RequestId = "REQ-1038", RequestingShop = "Daily Brew Shop", SupplyingShop = "Cafe Wholesale", ItemQty = "Roasted Coffee Beans • 15 kg", FilterKey = "disputed", StatusClass = "rejected", StatusText = "Disputed", UpdatedAt = "Yesterday" },
                new AdminRequestRecord { RequestId = "REQ-1018", RequestingShop = "Sri Ganesh Mart", SupplyingShop = "Green Valley Provisions", ItemQty = "Basmati Rice • 15 Bags", FilterKey = "completed", StatusClass = "active", StatusText = "Completed", UpdatedAt = "2 days ago" }
            };
        }

        private void BindRequests()
        {
            var list = ViewState["AdminRequests"] as List<AdminRequestRecord>;
            if (list == null)
            {
                list = GetInitialRequests();
                ViewState["AdminRequests"] = list;
            }
            gvAdminRequests.DataSource = list;
            gvAdminRequests.DataBind();
        }

        protected void gvAdminRequests_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                var item = e.Row.DataItem as AdminRequestRecord;
                if (item != null)
                {
                    e.Row.Attributes["data-req-key"] = item.FilterKey;
                }
            }
        }

        protected void gvAdminRequests_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            string id = e.CommandArgument != null ? e.CommandArgument.ToString() : "";
            var list = ViewState["AdminRequests"] as List<AdminRequestRecord> ?? GetInitialRequests();
            var item = list.Find(r => r.RequestId == id);
            if (item != null)
            {
                if (e.CommandName == "ResolveDispute")
                {
                    item.FilterKey = "completed";
                    item.StatusClass = "active";
                    item.StatusText = "Resolved";
                    item.UpdatedAt = "Just now";
                    lblReqNotice.Text = "Dispute for " + id + " marked as Resolved.";
                }
                else if (e.CommandName == "ForceClose")
                {
                    item.FilterKey = "completed";
                    item.StatusClass = "active";
                    item.StatusText = "Closed";
                    item.UpdatedAt = "Just now";
                    lblReqNotice.Text = "Exchange " + id + " force-closed.";
                }
                lblReqNotice.Visible = true;
            }
            ViewState["AdminRequests"] = list;
            BindRequests();
        }
    }
}
