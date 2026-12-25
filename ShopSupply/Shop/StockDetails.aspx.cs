using System;
using System.Data;
using System.Globalization;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ShopSupply.Shop
{
    public partial class StockDetails : Page
    {
        Stock_bl stock;
        Requests_bl req;
        Notifications_bl notif;
        DataSet ds;

        protected int currentUserId = 0;
        protected string needRemaining = "Low";
        protected string needUrgency = "Standard";
        protected string needNotes = "No additional notes specified.";
        protected string surplusMoq = "1 unit";
        protected string surplusPickup = "Store pickup address available on request confirmation";
        protected string surplusCleanDesc = "Fresh retail surplus stock available for local shop-to-shop exchange.";
        protected string savingsText = "";
        protected bool hasDiscount = false;

        void startconn()
        {
            stock = new Stock_bl();
            stock.getcon();

            req = new Requests_bl();
            req.getcon();

            notif = new Notifications_bl();
            notif.getcon();
        }

        int getShopUserId()
        {
            if (Session["UserId"] == null || Session["Role"] == null || Session["Role"].ToString().Trim().ToLower() != "shop")
            {
                return 0;
            }

            int userId = 0;
            if (!int.TryParse(Session["UserId"].ToString(), out userId) || userId <= 0)
            {
                return 0;
            }
            return userId;
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            currentUserId = getShopUserId();
            if (currentUserId == 0)
            {
                Response.Redirect("~/Pages/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                filldatalist(currentUserId);
            }
        }

        void filldatalist(int userId)
        {
            currentUserId = userId;
            startconn();

            int targetStockId = 0;
            if (ViewState["StockId"] != null)
            {
                targetStockId = Convert.ToInt32(ViewState["StockId"]);
            }
            else if (Request.QueryString["id"] != null && Request.QueryString["id"].Trim() != "")
            {
                int qId = 0;
                if (int.TryParse(Request.QueryString["id"].Trim(), out qId) && qId > 0)
                {
                    targetStockId = qId;
                }
                else
                {
                    pnlNotFound.Visible = true;
                    pnlDetails.Visible = false;
                    return;
                }
            }

            ds = stock.selectStockDetails(userId, targetStockId);

            if (ds == null || ds.Tables.Count == 0 || ds.Tables[0].Rows.Count == 0)
            {
                pnlNotFound.Visible = true;
                pnlDetails.Visible = false;
                return;
            }

            pnlNotFound.Visible = false;
            pnlDetails.Visible = true;

            int stockId = Convert.ToInt32(ds.Tables[0].Rows[0]["Id"]);
            int ownerId = Convert.ToInt32(ds.Tables[0].Rows[0]["UserId"]);
            bool isOwner = (ownerId == userId);

            string title = ds.Tables[0].Rows[0]["ProductName"].ToString().Trim();
            string code = ds.Tables[0].Rows[0]["ProductCode"].ToString().Trim();
            string rawDesc = ds.Tables[0].Rows[0]["Description"].ToString().Trim();
            int qty = Convert.ToInt32(ds.Tables[0].Rows[0]["Quantity"]);
            string unit = ds.Tables[0].Rows[0]["Unit"].ToString().Trim();
            decimal originalPrice = Convert.ToDecimal(ds.Tables[0].Rows[0]["OriginalPrice"]);
            decimal sellingPrice = Convert.ToDecimal(ds.Tables[0].Rows[0]["SellingPrice"]);
            string status = ds.Tables[0].Rows[0]["Status"].ToString().Trim();
            string statusLower = status.ToLower();
            bool isNeed = (statusLower == "need" || code.ToUpper().StartsWith("NEED-"));

            ViewState["StockId"] = stockId;
            ViewState["OwnerId"] = ownerId;
            ViewState["CurrentStatus"] = status;
            ViewState["ItemTitle"] = title;

            if (rawDesc.Contains("[NeedMeta]"))
            {
                int idx = rawDesc.IndexOf("[NeedMeta]");
                needNotes = idx > 0 ? rawDesc.Substring(0, idx).Trim() : "Urgent inventory required for store shelf.";
                string[] parts = rawDesc.Substring(idx).Split('|');
                for (int i = 0; i < parts.Length; i++)
                {
                    string p = parts[i].Trim();
                    if (p.StartsWith("Remaining:")) needRemaining = p.Replace("Remaining:", "").Trim();
                    if (p.StartsWith("Urgency:")) needUrgency = p.Replace("Urgency:", "").Trim();
                }
            }
            else if (rawDesc != "")
            {
                needNotes = rawDesc;
            }

            surplusMoq = "1 " + unit;
            surplusPickup = ds.Tables[0].Rows[0]["StoreAddress"].ToString().Trim();
            if (surplusPickup == "") surplusPickup = "Store pickup address available on request confirmation";
            if (rawDesc.Contains("[Logistics]"))
            {
                int idx = rawDesc.IndexOf("[Logistics]");
                surplusCleanDesc = idx > 0 ? rawDesc.Substring(0, idx).Trim() : "";
                if (surplusCleanDesc == "") surplusCleanDesc = "Fresh retail surplus stock available for local shop-to-shop exchange.";
                string[] parts = rawDesc.Substring(idx).Split('|');
                for (int i = 0; i < parts.Length; i++)
                {
                    string p = parts[i].Trim();
                    if (p.StartsWith("MOQ:")) surplusMoq = p.Replace("MOQ:", "").Trim() + " " + unit;
                    if (p.StartsWith("Pickup:") && p.Replace("Pickup:", "").Trim() != "") surplusPickup = p.Replace("Pickup:", "").Trim();
                }
            }
            else if (rawDesc != "")
            {
                surplusCleanDesc = rawDesc;
            }

            hasDiscount = (originalPrice > sellingPrice && originalPrice > 0);
            if (hasDiscount)
            {
                decimal diff = originalPrice - sellingPrice;
                decimal pct = (diff * 100m) / originalPrice;
                savingsText = "Save \u20B9" + diff.ToString("0.##") + " / " + unit + " (" + pct.ToString("0.0") + "% OFF)";
            }

            dlStockDetails.DataSource = ds;
            dlStockDetails.DataBind();

            pnlBuyerInterest.Visible = isOwner;
            if (isOwner)
            {
                DataSet dsOffers = req.selectTopOffersByStockId(stockId);
                int offerCount = dsOffers.Tables[0].Rows.Count;
                litOfferCount.Text = offerCount + (offerCount == 1 ? " Request" : " Requests");
                dlOffers.DataSource = offerCount > 0 ? dsOffers : null;
                dlOffers.DataBind();
                pnlNoOffers.Visible = (offerCount == 0);
            }

            pnlAcceptSupply.Visible = (isNeed && !isOwner);
            if (pnlAcceptSupply.Visible)
            {
                txtSupplyQty.Text = qty.ToString();
                if (sellingPrice > 0) txtSupplyPrice.Text = sellingPrice.ToString("0.##", CultureInfo.InvariantCulture);
            }

            pnlRequestStock.Visible = (!isNeed && !isOwner && statusLower == "active");
            if (pnlRequestStock.Visible)
            {
                txtReqQty.Text = "1";
                txtReqPrice.Text = sellingPrice.ToString("0.##", CultureInfo.InvariantCulture);
            }
        }

        protected void dlStockDetails_ItemCommand(object source, DataListCommandEventArgs e)
        {
            if (e.CommandName == "TogglePause") TogglePause();
            else if (e.CommandName == "DeleteStock") DeleteStock();
        }

        void TogglePause()
        {
            int userId = getShopUserId();
            if (userId == 0)
            {
                Response.Redirect("~/Pages/Login.aspx");
                return;
            }

            if (ViewState["StockId"] == null || ViewState["CurrentStatus"] == null) return;
            int stockId = Convert.ToInt32(ViewState["StockId"]);
            string curStatus = ViewState["CurrentStatus"].ToString().Trim().ToLower();
            string nextStatus = (curStatus == "paused") ? "Active" : "Paused";

            startconn();
            stock.togglePauseStatus(stockId, userId, nextStatus);
            filldatalist(userId);
            ShowMessage("Listing status updated to " + nextStatus + ".", true);
        }

        void DeleteStock()
        {
            int userId = getShopUserId();
            if (userId == 0)
            {
                Response.Redirect("~/Pages/Login.aspx");
                return;
            }

            if (ViewState["StockId"] == null) return;
            int stockId = Convert.ToInt32(ViewState["StockId"]);

            startconn();
            int reqCount = req.countByStockId(stockId);
            if (reqCount > 0)
            {
                filldatalist(userId);
                ShowMessage("Cannot delete listing because it has " + reqCount + " trade request(s). You can Pause it instead.", false);
                return;
            }

            stock.delete(stockId, userId);
            Response.Redirect("MyStock.aspx");
        }

        protected void btnAcceptSupply_Click(object sender, EventArgs e)
        {
            int userId = getShopUserId();
            if (userId == 0)
            {
                Response.Redirect("~/Pages/Login.aspx");
                return;
            }

            if (ViewState["StockId"] == null || ViewState["OwnerId"] == null) return;
            int stockId = Convert.ToInt32(ViewState["StockId"]);
            int needOwnerId = Convert.ToInt32(ViewState["OwnerId"]);

            if (needOwnerId == userId)
            {
                filldatalist(userId);
                ShowMessage("You cannot fulfill your own need listing.", false);
                return;
            }

            int supplyQty = 0;
            decimal unitRate = 0m;
            if (!int.TryParse(txtSupplyQty.Text.Trim(), out supplyQty) || supplyQty <= 0)
            {
                filldatalist(userId);
                ShowMessage("Please enter a valid supply quantity greater than 0.", false);
                return;
            }

            if (txtSupplyPrice.Text.Trim() != "")
            {
                if (!decimal.TryParse(txtSupplyPrice.Text.Trim(), NumberStyles.Any, CultureInfo.InvariantCulture, out unitRate) || unitRate < 0)
                {
                    filldatalist(userId);
                    ShowMessage("Please enter a valid unit price.", false);
                    return;
                }
            }

            decimal totalAmt = supplyQty * unitRate;
            string note = txtSupplyNote.Text.Trim();
            string myShop = Session["ShopName"] != null ? Session["ShopName"].ToString().Trim() : "Partner Shop";
            string itemTitle = ViewState["ItemTitle"] != null ? ViewState["ItemTitle"].ToString() : "Stock";

            startconn();

            int nextId = req.selectNextRequestId();
            string reqCode = "REQ-" + (1050 + nextId);
            string gatePass = "GP-" + (1050 + nextId);

            req.insertRequest(reqCode, stockId, needOwnerId, userId, supplyQty, unitRate, totalAmt, "Accepted", "Need fulfillment offer", "Today", gatePass, note);
            notif.insertNotification(needOwnerId, "Need Request Accepted", myShop + " agreed to supply " + supplyQty + " units of " + itemTitle + " (" + reqCode + ").", "Exchange", nextId);

            Response.Redirect("RequestDetails.aspx?id=" + reqCode);
        }

        protected void btnRequestStock_Click(object sender, EventArgs e)
        {
            int userId = getShopUserId();
            if (userId == 0)
            {
                Response.Redirect("~/Pages/Login.aspx");
                return;
            }

            if (ViewState["StockId"] == null || ViewState["OwnerId"] == null) return;
            int stockId = Convert.ToInt32(ViewState["StockId"]);
            int sellerId = Convert.ToInt32(ViewState["OwnerId"]);

            if (sellerId == userId)
            {
                filldatalist(userId);
                ShowMessage("You cannot request your own surplus stock.", false);
                return;
            }

            int reqQty = 0;
            decimal unitRate = 0m;
            if (!int.TryParse(txtReqQty.Text.Trim(), out reqQty) || reqQty <= 0)
            {
                filldatalist(userId);
                ShowMessage("Please enter a valid quantity greater than 0.", false);
                return;
            }

            if (!decimal.TryParse(txtReqPrice.Text.Trim(), NumberStyles.Any, CultureInfo.InvariantCulture, out unitRate) || unitRate < 0)
            {
                filldatalist(userId);
                ShowMessage("Please enter a valid unit price.", false);
                return;
            }

            decimal totalAmt = reqQty * unitRate;
            string note = txtReqNote.Text.Trim();
            string myShop = Session["ShopName"] != null ? Session["ShopName"].ToString().Trim() : "Partner Shop";
            string itemTitle = ViewState["ItemTitle"] != null ? ViewState["ItemTitle"].ToString() : "Stock";

            startconn();

            int nextId = req.selectNextRequestId();
            string reqCode = "REQ-" + (1050 + nextId);

            req.insertRequest(reqCode, stockId, userId, sellerId, reqQty, unitRate, totalAmt, "Pending", note, "Tomorrow", "", "");
            notif.insertNotification(sellerId, "New trade proposal received", myShop + " requested " + reqQty + " units of " + itemTitle + " (" + reqCode + ").", "Request", nextId);

            Response.Redirect("RequestDetails.aspx?id=" + reqCode);
        }

        void ShowMessage(string msg, bool isSuccess)
        {
            pnlMessage.Visible = true;
            litMessage.Text = Server.HtmlEncode(msg);
            pnlMessage.CssClass = isSuccess ? "shop-alert shop-alert-success" : "shop-alert shop-alert-error";
        }
    }
}
