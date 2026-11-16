using System;
using System.Web.UI;

namespace ShopSupply.Shop
{
    public partial class RequestDetails : Page
    {
        protected void Page_Init(object sender, EventArgs e)
        {
            if (Session["UserId"] == null)
            {
                Session["UserId"] = "user_shop_01";
                Session["ShopName"] = "Green Valley Provisions";
                Session["OwnerName"] = "Rajesh Mehta";
            }
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            // Frontend only prototype
        }
    }
}
