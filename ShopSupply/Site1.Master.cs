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
        /// Sets the navigation view based on user login state
        /// </summary>
        private void SetNavigationView()
        {
            // Check if mvNavigation control exists before using it
            if (mvNavigation == null)
            {
                return;
            }

            if (Session["UserId"] != null)
            {
                // User is logged in - show logged-in navigation
                mvNavigation.ActiveViewIndex = 1;
            }
            else
            {
                // User is not logged in - show default navigation
                mvNavigation.ActiveViewIndex = 0;
            }
        }

        /// <summary>
        /// Handles logout action
        /// </summary>
        protected void Logout_Click(object sender, EventArgs e)
        {
            // Clear session
            Session["UserId"] = null;
            Session.Clear();
            Session.Abandon();

            // Redirect to home page
            Response.Redirect("~/Default.aspx");
        }
    }
}