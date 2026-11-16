using System;
using System.Collections.Generic;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ShopSupply.Shop
{
    public partial class Dashboard : Page
    {
        [Serializable]
        public class RecentRequestItem
        {
            public string RequestId { get; set; }
            public string ProductCode { get; set; }
            public string ProductName { get; set; }
            public string SKU { get; set; }
            public string RequestedQty { get; set; }
            public string RequesterName { get; set; }
            public string Location { get; set; }
            public string Rating { get; set; }
            public string ProposedTotal { get; set; }
            public string UnitPriceNote { get; set; }
            public string StatusClass { get; set; }
            public string StatusText { get; set; }
            public string ActionText { get; set; }
        }

        protected void Page_Init(object sender, EventArgs e)
        {
            // Seed mock shop session for frontend prototype so Master Page displays logged-in navigation
            if (Session["UserId"] == null)
            {
                Session["UserId"] = "user_shop_01";
                Session["ShopName"] = "Green Valley Provisions";
                Session["OwnerName"] = "Rajesh Mehta";
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                BindRecentRequests();
            }
        }

        private void BindRecentRequests()
        {
            var list = new List<RecentRequestItem>
            {
                new RecentRequestItem
                {
                    RequestId = "REQ-1042",
                    ProductCode = "OIL",
                    ProductName = "Fortune Sunlite Sunflower Oil 1L",
                    SKU = "SKU-GVP-0421",
                    RequestedQty = "30 pkts requested",
                    RequesterName = "Kaveri Supermarket",
                    Location = "Jayanagar • 5.4 km",
                    Rating = "4.8",
                    ProposedTotal = "₹3,450",
                    UnitPriceNote = "₹115 / pkt • MRP ₹135",
                    StatusClass = "pending",
                    StatusText = "Pending",
                    ActionText = "Review"
                },
                new RecentRequestItem
                {
                    RequestId = "REQ-1039",
                    ProductCode = "RICE",
                    ProductName = "India Gate Classic Basmati Rice 5kg",
                    SKU = "SKU-GVP-0388",
                    RequestedQty = "15 bags requested",
                    RequesterName = "Annapurna Grocers",
                    Location = "Koramangala • 3.8 km",
                    Rating = "4.9",
                    ProposedTotal = "₹6,900",
                    UnitPriceNote = "₹460 / bag • MRP ₹520",
                    StatusClass = "active",
                    StatusText = "Accepted",
                    ActionText = "Details"
                },
                new RecentRequestItem
                {
                    RequestId = "REQ-1031",
                    ProductCode = "DET",
                    ProductName = "Surf Excel Matic Front Load 2kg",
                    SKU = "SKU-GVP-0210",
                    RequestedQty = "10 packs requested",
                    RequesterName = "City Hypermarket",
                    Location = "Whitefield • 8.1 km",
                    Rating = "4.6",
                    ProposedTotal = "₹3,500",
                    UnitPriceNote = "₹350 / pack • MRP ₹420",
                    StatusClass = "rejected",
                    StatusText = "Declined",
                    ActionText = "Details"
                }
            };

            gvRecentRequests.DataSource = list;
            gvRecentRequests.DataBind();
        }

        protected void Page_PreRender(object sender, EventArgs e)
        {
            if (gvRecentRequests != null && gvRecentRequests.HeaderRow != null)
            {
                gvRecentRequests.UseAccessibleHeader = true;
                gvRecentRequests.HeaderRow.TableSection = TableRowSection.TableHeader;
            }
        }
    }
}
