using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ShopSupply.Admin
{
    public partial class ManageRequests : Page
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
        }

        void filldata()
        {
            startconn();
            litPendingShopBadge.Text = admin.selectPendingShopCount().ToString();
        }

        void fillgrid()
        {
            startconn();
            ds = admin.selectAllRequests();
            gvAdminRequests.DataSource = ds;
            gvAdminRequests.DataBind();
        }

        protected void gvAdminRequests_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int id = 0;
            if (!int.TryParse(Convert.ToString(e.CommandArgument), out id) || id <= 0) return;

            startconn();
            if (e.CommandName == "ResolveDispute")
            {
                admin.updateRequestStatus(id, "Resolved");
                lblReqNotice.Text = "Request #" + id + " marked as Resolved.";
                lblReqNotice.Visible = true;
            }
            else if (e.CommandName == "ForceClose")
            {
                admin.updateRequestStatus(id, "Completed");
                lblReqNotice.Text = "Exchange #" + id + " force-closed as Completed.";
                lblReqNotice.Visible = true;
            }

            fillgrid();
        }
    }
}
