using System;
using System.Collections.Generic;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ShopSupply.Admin
{
    public partial class Dashboard : Page
    {
        [Serializable]
        public class RecentShopItem
        {
            public string ShopId { get; set; }
            public string Initials { get; set; }
            public string ShopName { get; set; }
            public string Area { get; set; }
            public string GSTIN { get; set; }
            public string StatusClass { get; set; }
            public string StatusText { get; set; }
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
                BindRecentShops();
            }
        }

        private List<RecentShopItem> GetInitialShops()
        {
            return new List<RecentShopItem>
            {
                new RecentShopItem { ShopId = "SHP-109", Initials = "FJ", ShopName = "FreshJuice Corner", Area = "HSR Layout", GSTIN = "29CCCDD2222C1Z8", StatusClass = "pending", StatusText = "Pending" },
                new RecentShopItem { ShopId = "SHP-108", Initials = "DB", ShopName = "Daily Brew Shop", Area = "Indiranagar", GSTIN = "29DDDEE3333D1Z4", StatusClass = "pending", StatusText = "Pending" },
                new RecentShopItem { ShopId = "SHP-107", Initials = "SB", ShopName = "Shop B Packaging", Area = "Koramangala", GSTIN = "29EEEFF4444E1Z1", StatusClass = "active", StatusText = "Verified" },
                new RecentShopItem { ShopId = "SHP-106", Initials = "KS", ShopName = "Kaveri Supermarket", Area = "Jayanagar", GSTIN = "29BBBBB1111B1Z2", StatusClass = "active", StatusText = "Verified" }
            };
        }

        private void BindRecentShops()
        {
            var shops = ViewState["RecentShops"] as List<RecentShopItem>;
            if (shops == null)
            {
                shops = GetInitialShops();
                ViewState["RecentShops"] = shops;
            }
            gvRecentShops.DataSource = shops;
            gvRecentShops.DataBind();
        }

        protected void gvRecentShops_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "ApproveShop")
            {
                string id = e.CommandArgument != null ? e.CommandArgument.ToString() : "";
                var shops = ViewState["RecentShops"] as List<RecentShopItem> ?? GetInitialShops();
                var item = shops.Find(s => s.ShopId == id);
                if (item != null)
                {
                    item.StatusClass = "active";
                    item.StatusText = "Verified";
                    lblAdminNotice.Text = item.ShopName + " (" + id + ") approved and verified.";
                    lblAdminNotice.Visible = true;
                }
                ViewState["RecentShops"] = shops;
                BindRecentShops();
            }
        }
    }
}
