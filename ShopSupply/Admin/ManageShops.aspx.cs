using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ShopSupply.Admin
{
    public partial class ManageShops : Page
    {
        Admin_bl admin;
        DataSet ds;

        public int ShopCount { get; protected set; }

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
            ds = admin.selectAllShops();
            ShopCount = (ds != null && ds.Tables.Count > 0) ? ds.Tables[0].Rows.Count : 0;
            gvShops.DataSource = ds;
            gvShops.DataBind();
        }

        protected void gvShops_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int id = 0;
            if (!int.TryParse(Convert.ToString(e.CommandArgument), out id) || id <= 0) return;

            startconn();
            if (e.CommandName == "ApproveShop" || e.CommandName == "ReactivateShop")
            {
                admin.updateShopStatus(id, "Verified", 1);
                lblShopAction.Text = "Shop SHP-" + id + " is now Verified.";
                lblShopAction.Visible = true;
            }
            else if (e.CommandName == "SuspendShop")
            {
                admin.updateShopStatus(id, "Suspended", 0);
                lblShopAction.Text = "Shop SHP-" + id + " has been Suspended.";
                lblShopAction.Visible = true;
            }

            filldata();
            fillgrid();
        }
    }
}
