using System;
using System.Data;
using System.Web.UI;

namespace ShopSupply.Shop
{
    public partial class StockDetails : Page
    {
        public bool IsNeedRequest { get; protected set; }
        public string ItemTitle { get; protected set; } = "Fortune Sunlite Sunflower Oil 1L Pouch";
        public string ItemCode { get; protected set; } = "SKU-GVP-0421";
        public string ItemCategory { get; protected set; } = "Grocery & Staples";
        public string RemainingQty { get; protected set; } = "5";
        public string NeededQty { get; protected set; } = "15";
        public string ItemUnit { get; protected set; } = "pieces";
        public string UrgencyLevel { get; protected set; } = "Urgent";
        public string TargetPriceText { get; protected set; } = "Open Quote";
        public string NeedNotesText { get; protected set; } = "Only 5 caps left on the counter. Need 15 caps urgently for today's bottling.";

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
                LoadItemDetails();
            }
        }

        private void LoadItemDetails()
        {
            string typeParam = (Request.QueryString["type"] ?? "").Trim().ToLower();
            if (typeParam == "need")
            {
                IsNeedRequest = true;
                ItemTitle = "28mm Bottle Caps";
                ItemCode = "NEED-104";
                ItemCategory = "Packaging / Caps";
                RemainingQty = "5";
                NeededQty = "15";
                ItemUnit = "pieces";
                UrgencyLevel = "Urgent";
                TargetPriceText = "₹2.50 / unit";
            }

            int id;
            if (int.TryParse(Request.QueryString["id"], out id) && id > 0)
            {
                try
                {
                    Stock_bl stock = new Stock_bl();
                    stock.getcon();
                    DataSet ds = stock.selectById(id);
                    if (ds != null && ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
                    {
                        DataRow row = ds.Tables[0].Rows[0];
                        string status = row["Status"] != null ? row["Status"].ToString() : "";
                        string code = row["ProductCode"] != null ? row["ProductCode"].ToString() : "";
                        IsNeedRequest = string.Equals(status, "Need", StringComparison.OrdinalIgnoreCase)
                            || code.StartsWith("NEED-", StringComparison.OrdinalIgnoreCase);

                        ItemTitle = row["ProductName"] != null ? row["ProductName"].ToString() : ItemTitle;
                        ItemCode = !string.IsNullOrEmpty(code) ? code : ItemCode;
                        ItemCategory = row["Category"] != null ? row["Category"].ToString() : ItemCategory;
                        NeededQty = row["Quantity"] != null ? row["Quantity"].ToString() : NeededQty;
                        ItemUnit = row["Unit"] != null ? row["Unit"].ToString() : ItemUnit;

                        if (row["SellingPrice"] != null && row["SellingPrice"] != DBNull.Value)
                        {
                            decimal p = Convert.ToDecimal(row["SellingPrice"]);
                            TargetPriceText = p > 0 ? string.Format("₹{0:0.##} / {1}", p, ItemUnit) : "Open Quote";
                        }

                        string rawDesc = row["Description"] != null ? row["Description"].ToString() : "";
                        if (rawDesc.Contains("[NeedMeta]"))
                        {
                            int idx = rawDesc.IndexOf("[NeedMeta]");
                            NeedNotesText = idx > 0 ? rawDesc.Substring(0, idx).Trim() : NeedNotesText;
                            string meta = rawDesc.Substring(idx);
                            foreach (string part in meta.Split('|'))
                            {
                                string p = part.Trim();
                                if (p.StartsWith("Remaining:")) RemainingQty = p.Replace("Remaining:", "").Trim();
                                else if (p.StartsWith("Urgency:")) UrgencyLevel = p.Replace("Urgency:", "").Trim();
                            }
                        }
                        else if (!string.IsNullOrEmpty(rawDesc))
                        {
                            NeedNotesText = rawDesc;
                        }
                    }
                }
                catch (Exception)
                {
                    // Fallback to prototype defaults if DB unavailable
                }
            }

            if (pnlNeedView != null) pnlNeedView.Visible = IsNeedRequest;
            if (pnlSurplusView != null) pnlSurplusView.Visible = !IsNeedRequest;
            if (txtSupplyQty != null && string.IsNullOrEmpty(txtSupplyQty.Text)) txtSupplyQty.Text = NeededQty;
        }

        protected void btnAcceptSupply_Click(object sender, EventArgs e)
        {
            Response.Redirect("~/Shop/Requests.aspx?mode=fulfill");
        }
    }
}
