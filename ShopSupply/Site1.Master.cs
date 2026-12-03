using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ShopSupply.Template
{
    public partial class Site1 : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                SetNavigationView();
            }
        }

        /// <summary>
        /// Sets the navigation view based on user login state and role
        /// </summary>
        private void SetNavigationView()
        {
            // Check if mvNavigation control exists before using it
            if (mvNavigation == null)
            {
                return;
            }

            string role = Convert.ToString(Session["Role"])?.Trim();

            if (string.Equals(role, "Admin", StringComparison.OrdinalIgnoreCase))
            {
                // Admin user - show admin navigation
                mvNavigation.SetActiveView(vwAdmin);
            }
            else if (Session["UserId"] != null)
            {
                // Logged-in shopkeeper - show logged-in navigation
                mvNavigation.SetActiveView(vwLoggedIn);
            }
            else
            {
                // User is not logged in - show default navigation
                mvNavigation.SetActiveView(vwLoggedOut);
            }
        }

        /// <summary>
        /// Handles logout action
        /// </summary>
        protected void Logout_Click(object sender, EventArgs e)
        {
            // Clear session
            Session["UserId"] = null;
            Session["Role"] = null;
            Session.Clear();
            Session.Abandon();

            // Redirect to home page
            Response.Redirect("~/Home.aspx");
        }
    }
}