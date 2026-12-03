using System;
using System.Collections.Generic;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ShopSupply.Admin
{
    public partial class ManageShops : Page
    {
        [Serializable]
        public class ShopRecord
        {
            public string ShopId { get; set; }
            public string Initials { get; set; }
            public string ShopName { get; set; }
            public string OwnerName { get; set; }
            public string Contact { get; set; }
            public string Area { get; set; }
            public string GSTIN { get; set; }
            public string FilterKey { get; set; }
            public string StatusClass { get; set; }
            public string StatusText { get; set; }
            public int ConnectedCount { get; set; }
        }

        public int ShopCount { get; protected set; }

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
                BindShops();
            }
        }

        private List<ShopRecord> GetInitialShops()
        {
            return new List<ShopRecord>
            {
                new ShopRecord { ShopId = "SHP-101", Initials = "GV", ShopName = "Green Valley Provisions", OwnerName = "Rajesh Mehta", Contact = "+91 98450 12345", Area = "Indiranagar", GSTIN = "29AAAAA0000A1Z5", FilterKey = "verified", StatusClass = "active", StatusText = "Verified", ConnectedCount = 19 },
                new ShopRecord { ShopId = "SHP-106", Initials = "KS", ShopName = "Kaveri Supermarket", OwnerName = "Suresh Ramanathan", Contact = "+91 98452 77890", Area = "Jayanagar", GSTIN = "29BBBBB1111B1Z2", FilterKey = "verified", StatusClass = "active", StatusText = "Verified", ConnectedCount = 14 },
                new ShopRecord { ShopId = "SHP-107", Initials = "SB", ShopName = "Shop B Packaging", OwnerName = "Vikram Patel", Contact = "+91 98801 44512", Area = "Koramangala", GSTIN = "29EEEFF4444E1Z1", FilterKey = "verified", StatusClass = "active", StatusText = "Verified", ConnectedCount = 22 },
                new ShopRecord { ShopId = "SHP-109", Initials = "FJ", ShopName = "FreshJuice Corner", OwnerName = "Anitha Rao", Contact = "+91 97400 22910", Area = "HSR Layout", GSTIN = "29CCCDD2222C1Z8", FilterKey = "pending", StatusClass = "pending", StatusText = "Pending Verification", ConnectedCount = 2 },
                new ShopRecord { ShopId = "SHP-108", Initials = "DB", ShopName = "Daily Brew Shop", OwnerName = "Karan Nair", Contact = "+91 99001 88776", Area = "Indiranagar", GSTIN = "29DDDEE3333D1Z4", FilterKey = "pending", StatusClass = "pending", StatusText = "Pending Verification", ConnectedCount = 4 },
                new ShopRecord { ShopId = "SHP-094", Initials = "OM", ShopName = "Omkar Traders", OwnerName = "Deepak Joshi", Contact = "+91 98440 55661", Area = "Whitefield", GSTIN = "29FFFGG5555F1Z9", FilterKey = "suspended", StatusClass = "rejected", StatusText = "Suspended", ConnectedCount = 0 }
            };
        }

        private void BindShops()
        {
            var shops = ViewState["AdminShops"] as List<ShopRecord>;
            if (shops == null)
            {
                shops = GetInitialShops();
                ViewState["AdminShops"] = shops;
            }
            ShopCount = shops.Count;
            gvShops.DataSource = shops;
            gvShops.DataBind();
        }

        protected void gvShops_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                var item = e.Row.DataItem as ShopRecord;
                if (item != null)
                {
                    e.Row.Attributes["data-status"] = item.FilterKey;
                }
            }
        }

        protected void gvShops_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            string id = e.CommandArgument != null ? e.CommandArgument.ToString() : "";
            var shops = ViewState["AdminShops"] as List<ShopRecord> ?? GetInitialShops();
            var shop = shops.Find(s => s.ShopId == id);
            if (shop != null)
            {
                if (e.CommandName == "ApproveShop" || e.CommandName == "ReactivateShop")
                {
                    shop.FilterKey = "verified";
                    shop.StatusClass = "active";
                    shop.StatusText = "Verified";
                    lblShopAction.Text = shop.ShopName + " is now Verified.";
                }
                else if (e.CommandName == "SuspendShop")
                {
                    shop.FilterKey = "suspended";
                    shop.StatusClass = "rejected";
                    shop.StatusText = "Suspended";
                    lblShopAction.Text = shop.ShopName + " has been Suspended.";
                }
                lblShopAction.Visible = true;
            }
            ViewState["AdminShops"] = shops;
            BindShops();
        }
    }
}
