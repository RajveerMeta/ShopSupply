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
                BindRequests();
            }
        }

        private void BindRequests()
        {
            var incoming = new List<IncomingRequestItem>
            {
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
                    StatusClass = "active",
                    StatusText = "Accepted • Gate Pass Ready",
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
                    StatusClass = "rejected",
                    StatusText = "Declined (Floor Price)",
                    BuyerMessage = "Proposal was declined due to price below minimum clearance threshold.",
                    PickupTime = "N/A",
                    ActionType = "declined"
                }
            };

            gvIncomingRequests.DataSource = incoming;
            gvIncomingRequests.DataBind();

            var outgoing = new List<OutgoingOrderItem>
            {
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
