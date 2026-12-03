using System;
using System.Collections.Generic;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ShopSupply.Shop
{
    public partial class Requests : Page
    {
        [Serializable]
        public class IncomingRequestItem
        {
            public string RequestId { get; set; }
            public string DateReceived { get; set; }
            public string ProductCode { get; set; }
            public string ProductName { get; set; }
            public string SKU { get; set; }
            public string RequestedQty { get; set; }
            public string RequesterName { get; set; }
            public string RequesterLocation { get; set; }
            public string RequesterRating { get; set; }
            public string OfferedAmount { get; set; }
            public string UnitRate { get; set; }
            public string RequestType { get; set; }
            public string RequestTypeClass { get; set; }
            public string StatusClass { get; set; }
            public string StatusText { get; set; }
            public string BuyerMessage { get; set; }
            public string PickupTime { get; set; }
            public string ActionType { get; set; }
        }

        [Serializable]
        public class OutgoingOrderItem
        {
            public string OrderId { get; set; }
            public string DateSent { get; set; }
            public string ProductCode { get; set; }
            public string ProductName { get; set; }
            public string SKU { get; set; }
            public string OrderedQty { get; set; }
            public string SellerName { get; set; }
            public string SellerLocation { get; set; }
            public string SellerRating { get; set; }
            public string TotalBill { get; set; }
            public string UnitRate { get; set; }
            public string OrderType { get; set; }
            public string OrderTypeClass { get; set; }
            public string StatusClass { get; set; }
            public string StatusText { get; set; }
            public string SellerNote { get; set; }
            public string PickupStatus { get; set; }
            public string ActionType { get; set; }
        }

        protected void Page_Init(object sender, EventArgs e)
        {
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
                string mode = (Request.QueryString["mode"] ?? "").Trim().ToLower();
                if (mode == "fulfill")
                {
                    pnlFulfillConfirm.Visible = true;
                    string item = (Request.QueryString["item"] ?? "caps").Trim().ToLower();
                    if (item == "bottles")
                    {
                        litFulfillTitle.Text = "Accept &amp; Supply: 500ml PET Bottles (12 left &bull; Needs 50 Units)";
                        litFulfillMeta.Text = "Requested by FreshJuice Corner (HSR Layout &bull; 3.4 km) &bull; Confirm to lock this fulfillment.";
                    }
                    else if (item == "coffee")
                    {
                        litFulfillTitle.Text = "Accept &amp; Supply: Roasted Coffee Beans (2 kg left &bull; Needs 15 kg)";
                        litFulfillMeta.Text = "Requested by Daily Brew Shop (Indiranagar &bull; 0.9 km) &bull; Confirm to lock this fulfillment.";
                    }
                }

                BindRequests();
            }
        }

        private List<IncomingRequestItem> GetInitialIncoming()
        {
            return new List<IncomingRequestItem>
            {
                new IncomingRequestItem
                {
                    RequestId = "REQ-1045",
                    DateReceived = "Just now • Indiranagar (1.2 km)",
                    ProductCode = "CAPS",
                    ProductName = "28mm Bottle Caps (5 left • Needs 15 Caps)",
                    SKU = "NEED-104",
                    RequestedQty = "15 caps",
                    RequesterName = "Shop A",
                    RequesterLocation = "Indiranagar (1.2 km)",
                    RequesterRating = "4.9",
                    OfferedAmount = "₹37.50",
                    UnitRate = "₹2.50 / cap",
                    RequestType = "Need Fulfillment",
                    RequestTypeClass = "pending",
                    StatusClass = "pending",
                    StatusText = "Pending Acceptance",
                    BuyerMessage = "Only 5 caps remaining on shelf. Need 15 caps urgently today.",
                    PickupTime = "Today, 4:00 PM",
                    ActionType = "review"
                },
                new IncomingRequestItem
                {
                    RequestId = "REQ-1042",
                    DateReceived = "Today, 2:15 PM • Indiranagar Zone",
                    ProductCode = "OIL",
                    ProductName = "Fortune Sunlite Sunflower Oil 1L Pouch",
                    SKU = "SKU-GVP-0421",
                    RequestedQty = "30 packets",
                    RequesterName = "Kaveri Supermarket",
                    RequesterLocation = "Jayanagar (5.4 km)",
                    RequesterRating = "4.8",
                    OfferedAmount = "₹3,450",
                    UnitRate = "₹115 / pkt",
                    RequestType = "Surplus Order",
                    RequestTypeClass = "active",
                    StatusClass = "pending",
                    StatusText = "Pending Review",
                    BuyerMessage = "Need 30 packets for corporate hampers. Pickup tomorrow at 11 AM with tempo.",
                    PickupTime = "2 Nov, 11:00 AM",
                    ActionType = "review"
                },
                new IncomingRequestItem
                {
                    RequestId = "REQ-1039",
                    DateReceived = "Today, 11:30 AM • Trade Code: #GP-889",
                    ProductCode = "RICE",
                    ProductName = "India Gate Classic Basmati Rice 5kg",
                    SKU = "SKU-GVP-0388",
                    RequestedQty = "15 bags",
                    RequesterName = "Annapurna Grocers",
                    RequesterLocation = "Koramangala 4th Block",
                    RequesterRating = "4.9",
                    OfferedAmount = "₹6,900",
                    UnitRate = "₹460 / bag",
                    RequestType = "Surplus Order",
                    RequestTypeClass = "active",
                    StatusClass = "active",
                    StatusText = "Accepted",
                    BuyerMessage = "15 bags segregated at rear loading bay. Ready for pickup tempo.",
                    PickupTime = "Tomorrow, 3:00 PM",
                    ActionType = "accepted"
                },
                new IncomingRequestItem
                {
                    RequestId = "REQ-1031",
                    DateReceived = "Closed Yesterday • Whitefield",
                    ProductCode = "DET",
                    ProductName = "Surf Excel Matic Front Load 2kg",
                    SKU = "SKU-GVP-0210",
                    RequestedQty = "10 packs",
                    RequesterName = "City Hypermarket",
                    RequesterLocation = "Whitefield Branch",
                    RequesterRating = "4.6",
                    OfferedAmount = "₹3,500",
                    UnitRate = "₹350 / pack",
                    RequestType = "Surplus Order",
                    RequestTypeClass = "active",
                    StatusClass = "rejected",
                    StatusText = "Declined",
                    BuyerMessage = "Proposal was declined due to price below minimum clearance threshold.",
                    PickupTime = "N/A",
                    ActionType = "declined"
                }
            };
        }

        private void BindRequests()
        {
            var incoming = ViewState["IncomingRequests"] as List<IncomingRequestItem>;
            if (incoming == null)
            {
                incoming = GetInitialIncoming();
                ViewState["IncomingRequests"] = incoming;
            }

            gvIncomingRequests.DataSource = incoming;
            gvIncomingRequests.DataBind();

            var outgoing = new List<OutgoingOrderItem>
            {
                new OutgoingOrderItem
                {
                    OrderId = "NEED-201",
                    DateSent = "Today, 1:10 PM • Indiranagar",
                    ProductCode = "CAPS",
                    ProductName = "28mm Bottle Caps (5 left • Need 15)",
                    SKU = "NEED-201",
                    OrderedQty = "15 caps",
                    SellerName = "Shop B Packaging",
                    SellerLocation = "Koramangala, Bengaluru",
                    SellerRating = "4.9",
                    TotalBill = "₹37.50",
                    UnitRate = "₹2.50 / cap",
                    OrderType = "Need Fulfillment",
                    OrderTypeClass = "pending",
                    StatusClass = "active",
                    StatusText = "Accepted by Supplier",
                    SellerNote = "Surplus 40 caps available. 15 caps packed for pickup.",
                    PickupStatus = "Ready Today",
                    ActionType = "confirmed"
                },
                new OutgoingOrderItem
                {
                    OrderId = "OUT-508",
                    DateSent = "Today, 9:00 AM • Chickpet",
                    ProductCode = "SALT",
                    ProductName = "Tata Salt 1kg Iodized Packets",
                    SKU = "SKU-GVP-0501",
                    OrderedQty = "100 packets",
                    SellerName = "Balaji Traders & Wholesalers",
                    SellerLocation = "Chickpet, Bengaluru",
                    SellerRating = "4.9",
                    TotalBill = "₹2,200",
                    UnitRate = "₹22 / pkt",
                    OrderType = "Surplus Order",
                    OrderTypeClass = "active",
                    StatusClass = "active",
                    StatusText = "Confirmed by Seller",
                    SellerNote = "Goods bundled in 4 cartons. Keep OTP #7712 ready for pickup.",
                    PickupStatus = "Pickup Ready Today",
                    ActionType = "confirmed"
                },
                new OutgoingOrderItem
                {
                    OrderId = "OUT-504",
                    DateSent = "Yesterday, 6:00 PM",
                    ProductCode = "GHEE",
                    ProductName = "Amul Pure Cow Ghee 1L Tin",
                    SKU = "SKU-GVP-0509",
                    OrderedQty = "20 tins",
                    SellerName = "Apex Dairy Distribution Hub",
                    SellerLocation = "Yeshwanthpur Industrial Suburb",
                    SellerRating = "4.7",
                    TotalBill = "₹11,800",
                    UnitRate = "₹590 / tin",
                    OrderType = "Surplus Order",
                    OrderTypeClass = "active",
                    StatusClass = "pending",
                    StatusText = "Awaiting Seller Approval",
                    SellerNote = "Order proposal awaiting warehouse stock confirmation.",
                    PickupStatus = "Pending Approval",
                    ActionType = "pending"
                }
            };

            gvOutgoingRequests.DataSource = outgoing;
            gvOutgoingRequests.DataBind();
        }

        protected void btnConfirmFulfill_Click(object sender, EventArgs e)
        {
            var incoming = ViewState["IncomingRequests"] as List<IncomingRequestItem> ?? GetInitialIncoming();
            var match = incoming.Find(r => r.RequestId == "REQ-1045");
            if (match != null)
            {
                match.StatusClass = "active";
                match.StatusText = "Accepted";
                match.ActionType = "accepted";
            }
            ViewState["IncomingRequests"] = incoming;
            pnlFulfillConfirm.Visible = false;
            lblActionStatus.Text = "Need Fulfillment accepted! Request #REQ-1045 is now marked Accepted and ready for dispatch.";
            lblActionStatus.Visible = true;
            BindRequests();
        }

        protected void gvIncomingRequests_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            string reqId = e.CommandArgument != null ? e.CommandArgument.ToString() : "";
            var incoming = ViewState["IncomingRequests"] as List<IncomingRequestItem> ?? GetInitialIncoming();
            var item = incoming.Find(r => r.RequestId == reqId);
            if (item != null)
            {
                if (e.CommandName == "AcceptReq")
                {
                    item.StatusClass = "active";
                    item.StatusText = "Accepted";
                    item.ActionType = "accepted";
                    lblActionStatus.Text = "Request " + reqId + " accepted.";
                }
                else if (e.CommandName == "DeclineReq")
                {
                    item.StatusClass = "rejected";
                    item.StatusText = "Declined";
                    item.ActionType = "declined";
                    lblActionStatus.Text = "Request " + reqId + " declined.";
                }
                else if (e.CommandName == "DispatchReq")
                {
                    item.StatusClass = "reserved";
                    item.StatusText = "Dispatched";
                    item.ActionType = "dispatched";
                    lblActionStatus.Text = "Request " + reqId + " marked as Dispatched.";
                }
                else if (e.CommandName == "CompleteReq")
                {
                    item.StatusClass = "active";
                    item.StatusText = "Completed";
                    item.ActionType = "completed";
                    lblActionStatus.Text = "Request " + reqId + " marked as Completed.";
                }
                lblActionStatus.Visible = true;
            }
            ViewState["IncomingRequests"] = incoming;
            BindRequests();
        }

        protected void Page_PreRender(object sender, EventArgs e)
        {
            if (gvIncomingRequests != null && gvIncomingRequests.HeaderRow != null)
            {
                gvIncomingRequests.UseAccessibleHeader = true;
                gvIncomingRequests.HeaderRow.TableSection = TableRowSection.TableHeader;
            }

            if (gvOutgoingRequests != null && gvOutgoingRequests.HeaderRow != null)
            {
                gvOutgoingRequests.UseAccessibleHeader = true;
                gvOutgoingRequests.HeaderRow.TableSection = TableRowSection.TableHeader;
            }
        }
    }
}
