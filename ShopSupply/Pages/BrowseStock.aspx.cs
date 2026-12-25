using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ShopSupply.Pages
{
    public partial class BrowseStock : Page
    {
        Stock_bl stock;
        DataSet ds;

        void startconn()
        {
            stock = new Stock_bl();
            stock.getcon();
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            fillcombo();
            filldatalist();
        }

        void fillcombo()
        {
            startconn();
            ddlLocationFilter.Items.Clear();
            ddlLocationFilter.Items.Add(new ListItem("All locations", ""));
            ds = stock.selectActiveCities();
            ddlLocationFilter.DataSource = ds;
            ddlLocationFilter.DataTextField = "CityName";
            ddlLocationFilter.DataValueField = "CityValue";
            ddlLocationFilter.DataBind();
        }

        void filldatalist()
        {
            startconn();
            ds = stock.selectBrowseStock();
            dlStock.DataSource = ds;
            dlStock.DataBind();
        }
    }
}
