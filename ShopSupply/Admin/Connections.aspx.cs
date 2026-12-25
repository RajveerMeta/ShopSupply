using System;
using System.Collections.Generic;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ShopSupply.Admin
{
    public partial class Connections : Page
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
            ds = admin.selectAllConnections();

            int activeCount = 0;
            int pendingCount = 0;
            List<string> clusters = new List<string>();

            if (ds != null && ds.Tables.Count > 0)
            {
                for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
                {
                    string st = ds.Tables[0].Rows[i]["Status"].ToString().Trim().ToLower();
                    string cl = ds.Tables[0].Rows[i]["Cluster"].ToString().Trim();
                    if (st == "active") activeCount++;
                    else if (st == "pending") pendingCount++;
                    if (cl != "" && !clusters.Contains(cl)) clusters.Add(cl);
                }
            }

            litActiveConnCount.Text = activeCount.ToString();
            litPendingConnCount.Text = pendingCount.ToString();
            litClustersSummary.Text = clusters.Count > 0 ? string.Join(" \u2022 ", clusters) : "Local Network";

            gvConnections.DataSource = ds;
            gvConnections.DataBind();
        }

        protected void gvConnections_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            int id = 0;
            if (!int.TryParse(Convert.ToString(e.CommandArgument), out id) || id <= 0) return;

            startconn();
            if (e.CommandName == "ApproveConn")
            {
                admin.updateConnectionStatus(id, "Active");
                lblConnStatus.Text = "Connection #" + id + " approved and active.";
                lblConnStatus.Visible = true;
            }
            else if (e.CommandName == "DisconnectConn")
            {
                admin.updateConnectionStatus(id, "Blocked");
                lblConnStatus.Text = "Connection #" + id + " disconnected.";
                lblConnStatus.Visible = true;
            }

            fillgrid();
        }
    }
}
