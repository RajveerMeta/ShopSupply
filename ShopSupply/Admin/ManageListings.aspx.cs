using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ShopSupply.Admin
{
    public partial class ManageListings : Page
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
            ds = admin.selectAllListings();
            gvListings.DataSource = ds;
            gvListings.DataBind();
        }

        protected void gvListings_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int id = 0;
            if (!int.TryParse(Convert.ToString(e.CommandArgument), out id) || id <= 0) return;

            startconn();
            if (e.CommandName == "FlagItem")
            {
                admin.updateListingStatus(id, "Flagged");
                lblListingStatus.Text = "Listing #" + id + " flagged for review.";
                lblListingStatus.Visible = true;
            }
            else if (e.CommandName == "RemoveItem")
            {
                admin.updateListingStatus(id, "Removed");
                lblListingStatus.Text = "Listing #" + id + " removed from marketplace.";
                lblListingStatus.Visible = true;
            }
            else if (e.CommandName == "RestoreItem")
            {
                ds = admin.selectListingById(id);
                string nextStatus = "Active";
                if (ds != null && ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
                {
                    string code = ds.Tables[0].Rows[0]["ProductCode"].ToString().Trim().ToUpper();
                    if (code.StartsWith("NEED-")) nextStatus = "Need";
                }
                admin.updateListingStatus(id, nextStatus);
                lblListingStatus.Text = "Listing #" + id + " restored as " + nextStatus + ".";
                lblListingStatus.Visible = true;
            }

            fillgrid();
        }
    }
}
