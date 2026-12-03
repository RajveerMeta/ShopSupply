using System;
using System.Collections.Generic;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ShopSupply.Admin
{
    public partial class ManageListings : Page
    {
        [Serializable]
        public class AdminListingItem
        {
            public string ListingId { get; set; }
            public string ItemName { get; set; }
            public string Category { get; set; }
            public string PostType { get; set; }
            public string PostTypeClass { get; set; }
            public string TypeKey { get; set; }
            public string ShopName { get; set; }
            public string Area { get; set; }
            public string QtyDisplay { get; set; }
            public string PostedDate { get; set; }
            public string StatusText { get; set; }
            public string StatusClass { get; set; }
            public string ModerationState { get; set; }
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
                BindListings();
            }
        }

        private List<AdminListingItem> GetInitialListings()
        {
            return new List<AdminListingItem>
            {
                new AdminListingItem { ListingId = "NEED-104", ItemName = "28mm Bottle Caps", Category = "Packaging / Caps", PostType = "NEED", PostTypeClass = "pending", TypeKey = "need", ShopName = "Kaveri Supermarket", Area = "Indiranagar", QtyDisplay = "5 left • Needs 15", PostedDate = "Today, 11:20 AM", StatusText = "Active", StatusClass = "active", ModerationState = "active" },
                new AdminListingItem { ListingId = "SKU-402", ItemName = "28mm Bottle Caps (Surplus)", Category = "Packaging / Caps", PostType = "SURPLUS", PostTypeClass = "active", TypeKey = "surplus", ShopName = "Shop B Packaging", Area = "Koramangala", QtyDisplay = "40 available", PostedDate = "Today, 9:45 AM", StatusText = "Active", StatusClass = "active", ModerationState = "active" },
                new AdminListingItem { ListingId = "NEED-105", ItemName = "500ml PET Bottles", Category = "Packaging / Caps", PostType = "NEED", PostTypeClass = "pending", TypeKey = "need", ShopName = "FreshJuice Corner", Area = "HSR Layout", QtyDisplay = "12 left • Needs 50", PostedDate = "Yesterday", StatusText = "Flagged", StatusClass = "rejected", ModerationState = "flagged" },
                new AdminListingItem { ListingId = "SKU-388", ItemName = "Premium Basmati Rice", Category = "Grocery & Staples", PostType = "SURPLUS", PostTypeClass = "active", TypeKey = "surplus", ShopName = "Shree Traders", Area = "Indiranagar", QtyDisplay = "120 available", PostedDate = "3 days ago", StatusText = "Expired", StatusClass = "inactive", ModerationState = "expired" }
            };
        }

        private void BindListings()
        {
            var list = ViewState["AdminListings"] as List<AdminListingItem>;
            if (list == null)
            {
                list = GetInitialListings();
                ViewState["AdminListings"] = list;
            }
            gvListings.DataSource = list;
            gvListings.DataBind();
        }

        protected void gvListings_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                var item = e.Row.DataItem as AdminListingItem;
                if (item != null)
                {
                    e.Row.Attributes["data-type"] = item.TypeKey;
                    e.Row.Attributes["data-state"] = item.ModerationState;
                }
            }
        }

        protected void gvListings_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            string id = e.CommandArgument != null ? e.CommandArgument.ToString() : "";
            var list = ViewState["AdminListings"] as List<AdminListingItem> ?? GetInitialListings();
            var item = list.Find(x => x.ListingId == id);
            if (item != null)
            {
                if (e.CommandName == "FlagItem")
                {
                    item.ModerationState = "flagged";
                    item.StatusClass = "rejected";
                    item.StatusText = "Flagged";
                    lblListingStatus.Text = "Listing " + id + " flagged for review.";
                }
                else if (e.CommandName == "RemoveItem")
                {
                    item.ModerationState = "removed";
                    item.StatusClass = "rejected";
                    item.StatusText = "Removed";
                    lblListingStatus.Text = "Listing " + id + " removed from marketplace.";
                }
                else if (e.CommandName == "RestoreItem")
                {
                    item.ModerationState = "active";
                    item.StatusClass = "active";
                    item.StatusText = "Active";
                    lblListingStatus.Text = "Listing " + id + " restored.";
                }
                lblListingStatus.Visible = true;
            }
            ViewState["AdminListings"] = list;
            BindListings();
        }
    }
}
