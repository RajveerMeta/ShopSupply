using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ShopSupply.Admin
{
    public partial class Dashboard : Page
    {
        Admin_bl admin;
        DataSet ds;

        void startconn()
        {
            admin = new Admin_bl();
            admin.getcon();
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserId"] == null || Session["Role"] == null || Session["Role"].ToString().Trim().ToLower() != "admin")
            {
                Response.Redirect("~/Pages/Login.aspx");
                return;
            }

            filldata();
            fillgrid();
            filldatalist();
        }

        void filldata()
        {
            startconn();

            int pendingShops = admin.selectPendingShopCount();
            int disputedReqs = admin.selectDisputedRequestCount();

            litPendingShopBadge.Text = pendingShops.ToString();
            litActionQueue.Text = pendingShops + " shop(s) awaiting verification \u2022 " + disputedReqs + " disputed/declined exchange(s) requiring review";

            ds = admin.selectDashboardStats();
            if (ds != null && ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
            {
                int verifiedShops = Convert.ToInt32(ds.Tables[0].Rows[0]["VerifiedShops"]);
                int activeNeeds = Convert.ToInt32(ds.Tables[0].Rows[0]["ActiveNeeds"]);
                int urgentNeeds = Convert.ToInt32(ds.Tables[0].Rows[0]["UrgentNeeds"]);
                int surplusListings = Convert.ToInt32(ds.Tables[0].Rows[0]["SurplusListings"]);
                int activeCategories = Convert.ToInt32(ds.Tables[0].Rows[0]["ActiveCategories"]);
                int totalReq = Convert.ToInt32(ds.Tables[0].Rows[0]["TotalRequests"]);
                int fulfilledReq = Convert.ToInt32(ds.Tables[0].Rows[0]["FulfilledRequests"]);

                litVerifiedShops.Text = verifiedShops.ToString();
                litVerifiedSub.Text = pendingShops + " pending verification";
                litActiveNeeds.Text = activeNeeds.ToString();
                litUrgentNeedsSub.Text = urgentNeeds + " urgent same-day needs";
                litSurplusListings.Text = surplusListings.ToString();
                litCategoriesSub.Text = "Across " + activeCategories + " active categories";
                double rate = totalReq > 0 ? (fulfilledReq * 100.0) / totalReq : 0.0;
                litFulfillmentRate.Text = rate.ToString("0.0") + "%";
                litCompletedExchangesSub.Text = fulfilledReq + " of " + totalReq + " exchanges fulfilled";
            }
        }

        void fillgrid()
        {
            startconn();
            ds = admin.selectRecentShops();
            gvRecentShops.DataSource = ds;
            gvRecentShops.DataBind();
        }

        void filldatalist()
        {
            startconn();
            ds = admin.selectLiveMatches();
            if (ds != null && ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
            {
                dlLiveMatches.DataSource = ds;
                dlLiveMatches.DataBind();
                pnlNoMatches.Visible = false;
            }
            else
            {
                dlLiveMatches.DataSource = null;
                dlLiveMatches.DataBind();
                pnlNoMatches.Visible = true;
            }
        }

        protected void gvRecentShops_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "ApproveShop")
            {
                int id = 0;
                if (int.TryParse(Convert.ToString(e.CommandArgument), out id) && id > 0)
                {
                    startconn();
                    admin.updateShopStatus(id, "Verified", 1);
                    lblAdminNotice.Text = "Shop ID #" + id + " approved and verified.";
                    lblAdminNotice.Visible = true;
                    filldata();
                    fillgrid();
                }
            }
        }
    }
}
