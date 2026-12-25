using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ShopSupply.Shop
{
    public partial class RequestDetails : Page
    {
        Requests_bl req;
        DataSet ds;

        protected int currentUserId = 0;

        void startconn()
        {
            req = new Requests_bl();
            req.getcon();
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

            int reqIdParam = 0;
            string reqCodeParam = "";
            if (ViewState["ReqId"] != null)
            {
                reqIdParam = Convert.ToInt32(ViewState["ReqId"]);
            }
            else if (Request.QueryString["id"] != null && Request.QueryString["id"].Trim() != "")
            {
                string qId = Request.QueryString["id"].Trim();
                int numId = 0;
                if (int.TryParse(qId, out numId) && numId > 0)
                {
                    reqIdParam = numId;
                }
                else
                {
                    reqCodeParam = qId;
                }
            }

            ds = req.selectRequestDetails(userId, reqIdParam, reqCodeParam);

            if (ds == null || ds.Tables.Count == 0 || ds.Tables[0].Rows.Count == 0)
            {
                pnlNotFound.Visible = true;
                pnlDetails.Visible = false;
                dlRequestDetails.DataSource = null;
                dlRequestDetails.DataBind();
                return;
            }

            pnlNotFound.Visible = false;
            pnlDetails.Visible = true;

            ViewState["ReqId"] = Convert.ToInt32(ds.Tables[0].Rows[0]["Id"]);
            ViewState["ReqQty"] = Convert.ToInt32(ds.Tables[0].Rows[0]["RequestedQty"]);

            litModalBuyerName.Text = ds.Tables[0].Rows[0]["BuyerShop"].ToString().Trim();
            txtCounterPrice.Text = Convert.ToDecimal(ds.Tables[0].Rows[0]["UnitRate"]).ToString("0.##");
            txtCounterNotes.Text = ds.Tables[0].Rows[0]["SellerNote"].ToString().Trim();

            dlRequestDetails.DataSource = ds;
            dlRequestDetails.DataBind();
        }

        protected void dlRequestDetails_ItemCommand(object source, DataListCommandEventArgs e)
        {
            if (e.CommandName == "AcceptReq") UpdateRequestStatus("Accepted", true);
            else if (e.CommandName == "DeclineReq") UpdateRequestStatus("Declined", false);
            else if (e.CommandName == "DispatchReq") UpdateRequestStatus("Dispatched", false);
            else if (e.CommandName == "CompleteReq") UpdateRequestStatus("Completed", false);
        }

        void UpdateRequestStatus(string newStatus, bool issueGatePass)
        {
            int userId = getShopUserId();
            if (userId == 0)
            {
                Response.Redirect("~/Pages/Login.aspx");
                return;
            }

            if (ViewState["ReqId"] == null) return;
            int reqId = Convert.ToInt32(ViewState["ReqId"]);

            startconn();
            int rows = req.updateStatusById(reqId, userId, newStatus, issueGatePass);

            filldatalist(userId);
            if (rows > 0)
            {
                ShowMessage("Request status updated to " + newStatus + ".", newStatus != "Declined");
            }
            else
            {
                ShowMessage("You are not allowed to update this request.", false);
            }
        }

        protected void btnSubmitCounter_Click(object sender, EventArgs e)
        {
            int userId = getShopUserId();
            if (userId == 0)
            {
                Response.Redirect("~/Pages/Login.aspx");
                return;
            }

            if (ViewState["ReqId"] == null || ViewState["ReqQty"] == null) return;
            int reqId = Convert.ToInt32(ViewState["ReqId"]);
            int qty = Convert.ToInt32(ViewState["ReqQty"]);

            decimal newRate = 0m;
            if (!decimal.TryParse(txtCounterPrice.Text.Trim(), out newRate) || newRate <= 0)
            {
                filldatalist(userId);
                ShowMessage("Please enter a valid positive counter price.", false);
                return;
            }

            decimal newTotal = qty * newRate;
            string note = txtCounterNotes.Text.Trim();

            startconn();
            int rows = req.updateCounterOffer(reqId, userId, newRate, newTotal, note);

            filldatalist(userId);
            if (rows > 0)
            {
                ShowMessage("Counter offer updated to Rs. " + newRate.ToString("N2") + " / unit.", true);
            }
            else
            {
                ShowMessage("You are not allowed to modify this request.", false);
            }
        }

        void ShowMessage(string msg, bool isSuccess)
        {
            pnlMessage.Visible = true;
            litMessage.Text = Server.HtmlEncode(msg);
            pnlMessage.CssClass = isSuccess ? "shop-alert shop-alert-success" : "shop-alert shop-alert-error";
        }
    }
}
