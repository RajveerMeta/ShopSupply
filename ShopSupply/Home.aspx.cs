using System;
using System.Data;
using System.Web.UI;

namespace ShopSupply.Template
{
    public partial class Home : Page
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
            filldata();
            filldatalist();
        }

        void filldata()
        {
            startconn();

            int listingCount = 0;
            int shopCount = 0;
            int catCount = 0;
            int reqCount = 0;
            int okCount = 0;

            ds = stock.selectHomeStats();
            if (ds != null && ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
            {
                listingCount = Convert.ToInt32(ds.Tables[0].Rows[0]["ListingCount"]);
                shopCount = Convert.ToInt32(ds.Tables[0].Rows[0]["ShopCount"]);
                catCount = Convert.ToInt32(ds.Tables[0].Rows[0]["CatCount"]);
                reqCount = Convert.ToInt32(ds.Tables[0].Rows[0]["ReqCount"]);
                okCount = Convert.ToInt32(ds.Tables[0].Rows[0]["OkCount"]);
            }

            litTopListings.Text = listingCount.ToString();
            litTopShops.Text = shopCount.ToString();
            litTopFulfilled.Text = okCount.ToString();

            litStatProducts.Text = listingCount.ToString();
            litStatSuppliers.Text = shopCount.ToString();
            litStatCategories.Text = catCount.ToString();
            litStatExchanges.Text = reqCount.ToString();

            ds = stock.selectHomeHeroMatch();
            if (ds != null && ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
            {
                string reqShop = ds.Tables[0].Rows[0]["ReqShop"].ToString().Trim();
                string supShop = ds.Tables[0].Rows[0]["SupShop"].ToString().Trim();
                string qtyUnit = ds.Tables[0].Rows[0]["RequestedQty"].ToString() + " " + ds.Tables[0].Rows[0]["Unit"].ToString();

                litHeroTag.Text = "Need Matched";
                litHeroQtyCat.Text = qtyUnit + " \u2022 " + ds.Tables[0].Rows[0]["Category"].ToString().Trim();
                litHeroReqAvatar.Text = reqShop.Length >= 2 ? reqShop.Substring(0, 2).ToUpper() : "A";
                litHeroReqShop.Text = reqShop;
                litHeroReqMeta.Text = "Requested " + qtyUnit + " of " + ds.Tables[0].Rows[0]["ProductName"].ToString().Trim();
                litHeroSupAvatar.Text = supShop.Length >= 2 ? supShop.Substring(0, 2).ToUpper() : "B";
                litHeroSupShop.Text = supShop;
                litHeroSupMeta.Text = ds.Tables[0].Rows[0]["SupCity"].ToString().Trim() + " \u2022 Status: " + ds.Tables[0].Rows[0]["Status"].ToString().Trim();
                litHeroFooterLeft.Text = ds.Tables[0].Rows[0]["ReqCity"].ToString().Trim() + " \u2022 Direct transfer";
                litHeroFooterRight.Text = ds.Tables[0].Rows[0]["RequestCode"].ToString().Trim();
                litHeroFloatTitle.Text = qtyUnit + " matched,";
                litHeroFloatSub.Text = "zero empty shelves.";
            }
            else
            {
                litHeroTag.Text = "Live Network";
                litHeroQtyCat.Text = listingCount + " Active Items";
                litHeroReqAvatar.Text = "A";
                litHeroReqShop.Text = "Local Need Requests";
                litHeroReqMeta.Text = "Post urgent low-stock needs";
                litHeroSupAvatar.Text = "B";
                litHeroSupShop.Text = "Nearby Shop Surplus";
                litHeroSupMeta.Text = "Ready for same-day pickup";
                litHeroFooterLeft.Text = shopCount + " local shops connected";
                litHeroFooterRight.Text = "Live Exchange";
                litHeroFloatTitle.Text = "Direct shop exchange,";
                litHeroFloatSub.Text = "zero empty shelves.";
            }
        }

        void filldatalist()
        {
            startconn();
            dlCategories.DataSource = stock.selectHomeCategories();
            dlCategories.DataBind();

            dlFeatured.DataSource = stock.selectHomeFeatured();
            dlFeatured.DataBind();
        }
    }
}
