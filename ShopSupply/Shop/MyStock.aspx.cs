using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ShopSupply.Shop
{
    public partial class MyStock : Page
    {
        protected int stockCount = 0;

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserId"] == null)
            {
                Response.Redirect("~/Pages/Login.aspx");
                return;
            }

            if (!IsPostBack)
            {
                fillgrid();
            }
        }

        void fillgrid()
        {
            try
            {
                int userId = Convert.ToInt32(Session["UserId"]);
                Stock_bl stock = new Stock_bl();
                stock.getcon();

                DataSet ds = stock.selectByUserId(userId);

                if (ds != null && ds.Tables.Count > 0)
                {
                    stockCount = ds.Tables[0].Rows.Count;
                    gvMyStock.DataSource = ds;
                    gvMyStock.DataBind();
                }
                else
                {
                    stockCount = 0;
                    gvMyStock.DataSource = null;
                    gvMyStock.DataBind();
                }
            }
            catch (Exception)
            {
                stockCount = 0;
                gvMyStock.DataSource = null;
                gvMyStock.DataBind();
            }
        }

        protected void gvMyStock_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "DeleteStock")
            {
                try
                {
                    int stockId = Convert.ToInt32(e.CommandArgument);
                    int userId = Convert.ToInt32(Session["UserId"]);
                    Stock_bl stock = new Stock_bl();
                    stock.getcon();
                    stock.delete(stockId, userId);

                    fillgrid();
                }
                catch (Exception)
                {
                    // Safe error handling
                }
            }
        }

        protected void gvMyStock_RowDataBound(object sender, GridViewRowEventArgs e)
        {
            if (e.Row.RowType == DataControlRowType.DataRow)
            {
                DataRowView rowView = (DataRowView)e.Row.DataItem;
                string name = rowView["ProductName"] != null ? rowView["ProductName"].ToString() : "";
                string cat = rowView["Category"] != null ? rowView["Category"].ToString() : "";
                string status = rowView["Status"] != null ? rowView["Status"].ToString() : "";

                e.Row.Attributes["data-name"] = name;
                e.Row.Attributes["data-category"] = cat;
                e.Row.Attributes["data-status"] = GetStatusClass(status);
            }
        }

        protected void Page_PreRender(object sender, EventArgs e)
        {
            if (gvMyStock != null && gvMyStock.HeaderRow != null)
            {
                gvMyStock.UseAccessibleHeader = true;
                gvMyStock.HeaderRow.TableSection = TableRowSection.TableHeader;
            }
        }

        public string GetShopName()
        {
            return Session["ShopName"] != null ? Session["ShopName"].ToString() : "Green Valley Provisions";
        }

        public string GetShopAvatar()
        {
            string name = GetShopName();
            string[] parts = name.Split(new char[] { ' ' }, StringSplitOptions.RemoveEmptyEntries);
            if (parts.Length >= 2)
            {
                return (parts[0][0].ToString() + parts[1][0].ToString()).ToUpper();
            }
            return name.Length >= 2 ? name.Substring(0, 2).ToUpper() : "SS";
        }

        public string GetShopDetails()
        {
            string owner = Session["OwnerName"] != null ? Session["OwnerName"].ToString() : "Store Owner";
            return "Owner: " + owner + " &bull; Verified Supplier";
        }

        public string GetStockCountText()
        {
            return stockCount + " items displayed";
        }

        public int GetStockCount()
        {
            return stockCount;
        }

        public string GetStatusClass(string status)
        {
            if (string.IsNullOrEmpty(status)) return "active";
            string s = status.Trim().ToLower();
            if (s.Contains("low")) return "low";
            if (s.Contains("reserve")) return "reserved";
            if (s.Contains("pause") || s.Contains("inactive")) return "inactive";
            return "active";
        }

        public string GetProductThumb(string name, string code)
        {
            if (!string.IsNullOrEmpty(code) && !code.StartsWith("SKU-"))
            {
                return code;
            }
            if (!string.IsNullOrEmpty(name))
            {
                string[] parts = name.Split(new char[] { ' ' }, StringSplitOptions.RemoveEmptyEntries);
                if (parts.Length >= 2)
                {
                    return (parts[0][0].ToString() + parts[1][0].ToString()).ToUpper();
                }
                if (parts[0].Length >= 2)
                {
                    return parts[0].Substring(0, 2).ToUpper();
                }
            }
            return "ST";
        }
    }
}
