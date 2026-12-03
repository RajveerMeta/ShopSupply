using System;
using System.Collections.Generic;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ShopSupply.Admin
{
    public partial class Connections : Page
    {
        [Serializable]
        public class ConnectionRecord
        {
            public string ConnId { get; set; }
            public string ShopA { get; set; }
            public string ShopB { get; set; }
            public string Cluster { get; set; }
            public string FilterKey { get; set; }
            public string StatusClass { get; set; }
            public string StatusText { get; set; }
            public int ExchangesCount { get; set; }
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
                BindConnections();
            }
        }

        private List<ConnectionRecord> GetInitialConnections()
        {
            return new List<ConnectionRecord>
            {
                new ConnectionRecord { ConnId = "CON-401", ShopA = "Kaveri Supermarket", ShopB = "Shop B Packaging", Cluster = "Indiranagar ↔ Koramangala", FilterKey = "active", StatusClass = "active", StatusText = "Active", ExchangesCount = 18 },
                new ConnectionRecord { ConnId = "CON-402", ShopA = "Green Valley Provisions", ShopB = "Daily Brew Shop", Cluster = "Indiranagar Cluster", FilterKey = "active", StatusClass = "active", StatusText = "Active", ExchangesCount = 11 },
                new ConnectionRecord { ConnId = "CON-403", ShopA = "FreshJuice Corner", ShopB = "Shop B Packaging", Cluster = "HSR ↔ Koramangala", FilterKey = "pending", StatusClass = "pending", StatusText = "Pending", ExchangesCount = 0 },
                new ConnectionRecord { ConnId = "CON-389", ShopA = "Omkar Traders", ShopB = "City Hypermarket", Cluster = "Whitefield Cluster", FilterKey = "blocked", StatusClass = "rejected", StatusText = "Blocked", ExchangesCount = 2 }
            };
        }

        private void BindConnections()
        {
            var list = ViewState["AdminConnections"] as List<ConnectionRecord>;
            if (list == null)
            {
                list = GetInitialConnections();
                ViewState["AdminConnections"] = list;
            }
            gvConnections.DataSource = list;
            gvConnections.DataBind();
        }

        protected void gvConnections_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                var item = e.Row.DataItem as ConnectionRecord;
                if (item != null)
                {
                    e.Row.Attributes["data-conn-status"] = item.FilterKey;
                }
            }
        }

        protected void gvConnections_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            string id = e.CommandArgument != null ? e.CommandArgument.ToString() : "";
            var list = ViewState["AdminConnections"] as List<ConnectionRecord> ?? GetInitialConnections();
            var item = list.Find(c => c.ConnId == id);
            if (item != null)
            {
                if (e.CommandName == "ApproveConn")
                {
                    item.FilterKey = "active";
                    item.StatusClass = "active";
                    item.StatusText = "Active";
                    lblConnStatus.Text = "Connection " + id + " (" + item.ShopA + " ↔ " + item.ShopB + ") approved.";
                }
                else if (e.CommandName == "DisconnectConn")
                {
                    item.FilterKey = "blocked";
                    item.StatusClass = "rejected";
                    item.StatusText = "Blocked";
                    lblConnStatus.Text = "Connection " + id + " disconnected.";
                }
                lblConnStatus.Visible = true;
            }
            ViewState["AdminConnections"] = list;
            BindConnections();
        }
    }
}
