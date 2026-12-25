using System;
using System.Data;
using System.Web.UI;

namespace ShopSupply.Shop
{
    public partial class Dashboard : Page
    {
        Users_bl user;
        Stock_bl stock;
        Requests_bl req;
        Notifications_bl notif;

        protected int totalStockCount = 0;

        void startconn()
        {
            user = new Users_bl();
            user.getcon();

            stock = new Stock_bl();
            stock.getcon();

            req = new Requests_bl();
            req.getcon();

            notif = new Notifications_bl();
            notif.getcon();
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserId"] == null)
            {
                Response.Redirect("~/Pages/Login.aspx");
                return;
            }

            int userId = 0;
            if (!int.TryParse(Session["UserId"].ToString(), out userId) || userId <= 0)
            {
                Session.Clear();
                Response.Redirect("~/Pages/Login.aspx");
                return;
            }

            if (Session["Role"] == null || Session["Role"].ToString().Trim().ToLower() != "shop")
            {
                Response.Redirect("~/Pages/Login.aspx");
                return;
            }

            startconn();
            filldata(userId);
            fillgrid(userId);
            filldatalist(userId);
        }

        void filldata(int userId)
        {
            DataSet dsUser = user.selectById(userId);

            if (dsUser == null || dsUser.Tables.Count == 0 || dsUser.Tables[0].Rows.Count == 0)
            {
                Session.Clear();
                Response.Redirect("~/Pages/Login.aspx");
                return;
            }

            string dbRole = dsUser.Tables[0].Rows[0]["Role"].ToString().Trim().ToLower();
            if (dbRole != "shop")
            {
                Session.Clear();
                Response.Redirect("~/Pages/Login.aspx");
                return;
            }

            string ownerName = dsUser.Tables[0].Rows[0]["OwnerName"].ToString().Trim();
            string email = dsUser.Tables[0].Rows[0]["Email"].ToString().Trim();
            string phone = dsUser.Tables[0].Rows[0]["Phone"].ToString().Trim();
            string gstin = dsUser.Tables[0].Rows[0]["GSTIN"].ToString().Trim();
            string city = dsUser.Tables[0].Rows[0]["City"].ToString().Trim();
            decimal rating = Convert.ToDecimal(dsUser.Tables[0].Rows[0]["Rating"]);

            litOwnerName.Text = ownerName;
            litTrustScore.Text = rating.ToString("0.0") + " / 5.0";

            string quickMeta = "";
            if (gstin != "") quickMeta = "GSTIN " + gstin;
            else if (email != "") quickMeta = email;
            if (city != "")
            {
                if (quickMeta != "") quickMeta += " \u2022 ";
                quickMeta += city;
            }
            else if (phone != "")
            {
                if (quickMeta != "") quickMeta += " \u2022 ";
                quickMeta += phone;
            }
            litQuickProfileMeta.Text = quickMeta;

            int totalAvailableQty = 0;
            DataSet dsStock = stock.selectShopStockSummary(userId);
            if (dsStock != null && dsStock.Tables.Count > 0 && dsStock.Tables[0].Rows.Count > 0)
            {
                totalStockCount = Convert.ToInt32(dsStock.Tables[0].Rows[0]["TotalStock"]);
                int activeStock = Convert.ToInt32(dsStock.Tables[0].Rows[0]["ActiveStock"]);
                int reservedStock = Convert.ToInt32(dsStock.Tables[0].Rows[0]["ReservedStock"]);
                int weeklyAdded = Convert.ToInt32(dsStock.Tables[0].Rows[0]["WeeklyAdded"]);
                int lowStockCount = Convert.ToInt32(dsStock.Tables[0].Rows[0]["LowStockCount"]);
                totalAvailableQty = Convert.ToInt32(dsStock.Tables[0].Rows[0]["TotalAvailQty"]);
                string firstLowText = dsStock.Tables[0].Rows[0]["FirstLowText"].ToString().Trim();

                litTotalStock.Text = totalStockCount.ToString();
                litWeeklyAdded.Text = "+" + weeklyAdded;
                litActiveStock.Text = activeStock.ToString();
                litReservedStock.Text = reservedStock + " on reserve";
                litQuickStockCount.Text = totalStockCount.ToString();
                litQuickStockMeta.Text = totalStockCount + " items listed \u2022 " + activeStock + " active";
                litTotalAvailableQty.Text = totalAvailableQty.ToString();
                litLowStockCountText.Text = lowStockCount + " low-stock items";

                pnlLowStockAlert.Visible = (firstLowText != "");
                if (pnlLowStockAlert.Visible)
                {
                    litLowStockTitle.Text = firstLowText;
                    litLowStockMessage.Text = lowStockCount + " item(s) flagged low or needing restock.";
                }

                litTurnoverLead.Text = totalStockCount > 0
                    ? ("You currently have " + totalStockCount + " posted listing(s) with " + totalAvailableQty + " total available units.")
                    : "No inventory items have been posted for this shop yet.";
            }

            DataSet dsReq = req.selectShopRequestSummary(userId);
            if (dsReq != null && dsReq.Tables.Count > 0 && dsReq.Tables[0].Rows.Count > 0)
            {
                int incomingCount = Convert.ToInt32(dsReq.Tables[0].Rows[0]["IncomingCount"]);
                int outgoingCount = Convert.ToInt32(dsReq.Tables[0].Rows[0]["OutgoingCount"]);
                int incomingPending = Convert.ToInt32(dsReq.Tables[0].Rows[0]["IncomingPending"]);
                int outgoingPending = Convert.ToInt32(dsReq.Tables[0].Rows[0]["OutgoingPending"]);
                int approvedCount = Convert.ToInt32(dsReq.Tables[0].Rows[0]["ApprovedCount"]);
                int rejectedCount = Convert.ToInt32(dsReq.Tables[0].Rows[0]["RejectedCount"]);
                int completedCount = Convert.ToInt32(dsReq.Tables[0].Rows[0]["CompletedCount"]);
                decimal completedAmount = Convert.ToDecimal(dsReq.Tables[0].Rows[0]["CompletedAmount"]);

                int totalRequests = incomingCount + outgoingCount;
                int totalPending = incomingPending + outgoingPending;

                litPendingRequests.Text = totalPending.ToString();
                litIncomingPending.Text = incomingPending + " Incoming";
                litOutgoingPending.Text = outgoingPending + " Outgoing";
                litCompletedExchanges.Text = completedCount.ToString();
                litCompletedAmount.Text = "\u20B9" + completedAmount.ToString("N0");
                litViewAllRequestsCount.Text = incomingCount.ToString();
                litQuickRequestMeta.Text = totalRequests + " total requests \u2022 " + totalPending + " pending action";
                litApprovedRequests.Text = approvedCount.ToString();
                litTotalRequestsSub.Text = totalRequests + " total requests";
                litRejectedRequests.Text = rejectedCount.ToString();
                litTrustSummary.Text = "Verified Account \u2022 " + completedCount + " Completed Local Exchange(s)";
            }

            litViewAllAlertsCount.Text = notif.selectByUserId(userId).Tables[0].Rows.Count.ToString();
        }

        void fillgrid(int userId)
        {
            DataSet dsTopIn = req.selectTopIncomingBySellerId(userId);
            gvRecentRequests.DataSource = dsTopIn;
            gvRecentRequests.DataBind();
        }

        void filldatalist(int userId)
        {
            DataSet dsCat = stock.selectCategorySummaryByUserId(userId);
            if (dsCat != null && dsCat.Tables.Count > 0 && dsCat.Tables[0].Rows.Count > 0)
            {
                dlCategoryPerformance.DataSource = dsCat;
                dlCategoryPerformance.DataBind();
                pnlNoCategoryData.Visible = false;
            }
            else
            {
                dlCategoryPerformance.DataSource = null;
                dlCategoryPerformance.DataBind();
                pnlNoCategoryData.Visible = true;
            }

            DataSet dsRecentStock = stock.selectTopRecentByUserId(userId);
            if (dsRecentStock != null && dsRecentStock.Tables.Count > 0 && dsRecentStock.Tables[0].Rows.Count > 0)
            {
                dlRecentActivity.DataSource = dsRecentStock;
                dlRecentActivity.DataBind();
                pnlNoActivity.Visible = false;
            }
            else
            {
                dlRecentActivity.DataSource = null;
                dlRecentActivity.DataBind();
                pnlNoActivity.Visible = true;
            }

            DataSet dsNeeds = stock.selectOtherShopNeeds(userId);
            if (dsNeeds != null && dsNeeds.Tables.Count > 0 && dsNeeds.Tables[0].Rows.Count > 0)
            {
                litNearbyNeedsCount.Text = dsNeeds.Tables[0].Rows.Count + " Open";
                dlNearbyNeeds.DataSource = dsNeeds;
                dlNearbyNeeds.DataBind();
                pnlNoNearbyNeeds.Visible = false;
            }
            else
            {
                litNearbyNeedsCount.Text = "0 Open";
                dlNearbyNeeds.DataSource = null;
                dlNearbyNeeds.DataBind();
                pnlNoNearbyNeeds.Visible = true;
            }

            DataSet dsTop = notif.selectTopByUserId(userId);
            if (dsTop != null && dsTop.Tables.Count > 0 && dsTop.Tables[0].Rows.Count > 0)
            {
                dlRecentAlerts.DataSource = dsTop;
                dlRecentAlerts.DataBind();
                pnlNoAlerts.Visible = false;
            }
            else
            {
                dlRecentAlerts.DataSource = null;
                dlRecentAlerts.DataBind();
                pnlNoAlerts.Visible = true;
            }
        }
    }
}
