using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ShopSupply.Shop
{
    public partial class Requests : Page
    {
        Requests_bl req;
        Notifications_bl notif;
        DataSet ds;

        protected int incomingCount = 0;
        protected int incomingPendingCount = 0;
        protected int outgoingCount = 0;
        protected int outgoingReadyCount = 0;
        protected int unreadNotifCount = 0;

        void startconn()
        {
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

            if (!IsPostBack && Request.QueryString["mode"] != null && Request.QueryString["mode"].Trim().ToLower() == "fulfill")
            {
                filldata(userId);
            }

            fillgrid(userId);
        }

        void filldata(int userId)
        {
            startconn();
            ds = req.selectPendingFulfillBanner(userId);

            if (ds != null && ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
            {
                pnlFulfillConfirm.Visible = true;
                string reqCode = ds.Tables[0].Rows[0]["RequestCode"].ToString();
                ViewState["FulfillReqCode"] = reqCode;
                litFulfillTitle.Text = Server.HtmlEncode("Accept & Supply: " + ds.Tables[0].Rows[0]["ProductName"].ToString() + " (Needs " + ds.Tables[0].Rows[0]["RequestedQty"].ToString() + " " + ds.Tables[0].Rows[0]["Unit"].ToString() + ")");
                litFulfillMeta.Text = Server.HtmlEncode("Requested by " + ds.Tables[0].Rows[0]["ShopName"].ToString() + " (" + ds.Tables[0].Rows[0]["City"].ToString() + ") \u2022 Request " + reqCode);
            }
        }

        void fillgrid(int userId)
        {
            startconn();

            ds = req.selectIncomingGrid(userId);
            gvIncomingRequests.DataSource = ds;
            gvIncomingRequests.DataBind();

            incomingCount = ds.Tables[0].Rows.Count;
            incomingPendingCount = 0;
            for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
            {
                if (ds.Tables[0].Rows[i]["Status"].ToString().Trim().ToLower() == "pending")
                {
                    incomingPendingCount++;
                }
            }

            ds = req.selectOutgoingGrid(userId);
            gvOutgoingRequests.DataSource = ds;
            gvOutgoingRequests.DataBind();

            outgoingCount = ds.Tables[0].Rows.Count;
            outgoingReadyCount = 0;
            for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
            {
                string st = ds.Tables[0].Rows[i]["Status"].ToString().Trim().ToLower();
                if (st == "accepted" || st == "approved" || st == "dispatched")
                {
                    outgoingReadyCount++;
                }
            }

            unreadNotifCount = notif.selectUnreadCount(userId);
        }

        protected void btnConfirmFulfill_Click(object sender, EventArgs e)
        {
            int userId = Convert.ToInt32(Session["UserId"]);

            if (ViewState["FulfillReqCode"] != null)
            {
                string reqCode = ViewState["FulfillReqCode"].ToString();
                startconn();
                req.updateStatusByCode(reqCode, userId, "Accepted");
                lblActionStatus.Text = "Request " + reqCode + " accepted.";
                lblActionStatus.Visible = true;
            }

            pnlFulfillConfirm.Visible = false;
            fillgrid(userId);
        }

        protected void gvIncomingRequests_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int userId = Convert.ToInt32(Session["UserId"]);
            string reqCode = e.CommandArgument != null ? e.CommandArgument.ToString().Trim() : "";

            if (reqCode != "")
            {
                startconn();
                if (e.CommandName == "AcceptReq")
                {
                    req.updateStatusByCode(reqCode, userId, "Accepted");
                    lblActionStatus.Text = "Request " + reqCode + " accepted.";
                    lblActionStatus.Visible = true;
                }
                else if (e.CommandName == "DeclineReq")
                {
                    req.updateStatusByCode(reqCode, userId, "Declined");
                    lblActionStatus.Text = "Request " + reqCode + " declined.";
                    lblActionStatus.Visible = true;
                }
                else if (e.CommandName == "DispatchReq")
                {
                    req.updateStatusByCode(reqCode, userId, "Dispatched");
                    lblActionStatus.Text = "Request " + reqCode + " marked as Dispatched.";
                    lblActionStatus.Visible = true;
                }
                else if (e.CommandName == "CompleteReq")
                {
                    req.updateStatusByCode(reqCode, userId, "Completed");
                    lblActionStatus.Text = "Request " + reqCode + " marked as Completed.";
                    lblActionStatus.Visible = true;
                }
            }

            fillgrid(userId);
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
