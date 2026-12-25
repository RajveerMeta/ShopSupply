using System;
using System.Data;
using System.Web.UI;

namespace ShopSupply.Shop
{
    public partial class ShopTopbar : UserControl
    {
        Users_bl user;
        DataSet ds;

        public string ActiveTab { get; set; } = "";
        public string ActionText { get; set; } = "";
        public string ActionUrl { get; set; } = "";
        public bool IsActionPrimary { get; set; } = false;
        public bool ShowTradeStatus { get; set; } = false;

        protected string shopAvatar = "SS";
        protected string shopName = "Shop";
        protected string shopMeta = "";
        protected string tradeStatusText = "Open for Exchange";
        protected int pendingReqCount = 0;
        protected int unreadNotifCount = 0;

        void startconn()
        {
            user = new Users_bl();
            user.getcon();
        }

        protected void Page_PreRender(object sender, EventArgs e)
        {
            if (Session["ShopName"] != null && Session["ShopName"].ToString().Trim() != "")
            {
                shopName = Session["ShopName"].ToString().Trim();
                shopAvatar = GetInitials(shopName);
            }

            if (Session["OwnerName"] != null && Session["OwnerName"].ToString().Trim() != "")
            {
                shopMeta = "Owner: " + Session["OwnerName"].ToString().Trim() + " \u2022 Verified Supplier";
            }

            int userId = 0;
            if (Session["UserId"] != null && int.TryParse(Session["UserId"].ToString(), out userId) && userId > 0)
            {
                startconn();

                ds = user.selectById(userId);
                if (ds != null && ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
                {
                    shopName = ds.Tables[0].Rows[0]["ShopName"].ToString().Trim();
                    shopAvatar = GetInitials(shopName);

                    string address = ds.Tables[0].Rows[0]["StoreAddress"].ToString().Trim();
                    string city = ds.Tables[0].Rows[0]["City"].ToString().Trim();
                    string gstin = ds.Tables[0].Rows[0]["GSTIN"].ToString().Trim();
                    string owner = ds.Tables[0].Rows[0]["OwnerName"].ToString().Trim();
                    int isOpen = Convert.ToInt32(ds.Tables[0].Rows[0]["IsOpenForTrade"]);

                    tradeStatusText = isOpen == 1 ? "Open for Exchange" : "Closed for Exchange";

                    string meta = "";
                    if (address != "") meta = address;
                    if (city != "")
                    {
                        if (meta != "") meta += ", ";
                        meta += city;
                    }
                    if (gstin != "")
                    {
                        if (meta != "") meta += " \u2022 ";
                        meta += "GSTIN: " + gstin;
                    }
                    if (meta == "" && owner != "")
                    {
                        meta = "Owner: " + owner + " \u2022 Verified Supplier";
                    }
                    shopMeta = meta;
                }

                ds = user.selectTopbarCounts(userId);
                if (ds != null && ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
                {
                    pendingReqCount = Convert.ToInt32(ds.Tables[0].Rows[0]["PendingReqCount"]);
                    unreadNotifCount = Convert.ToInt32(ds.Tables[0].Rows[0]["UnreadNotifCount"]);
                }
            }
        }

        protected string GetActiveClass(string tabName)
        {
            if (ActiveTab != null && ActiveTab.Trim().ToLower() == tabName.ToLower())
            {
                return "is-active";
            }
            return "";
        }

        private string GetInitials(string name)
        {
            if (name == null || name.Trim() == "") return "SS";

            string[] parts = name.Trim().Split(' ');
            if (parts.Length >= 2 && parts[0] != "" && parts[1] != "")
            {
                return (parts[0][0].ToString() + parts[1][0].ToString()).ToUpper();
            }

            if (name.Trim().Length >= 2) return name.Trim().Substring(0, 2).ToUpper();
            return name.Trim().ToUpper();
        }
    }
}
