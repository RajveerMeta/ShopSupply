using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ShopSupply.Shop
{
    public partial class MyStock : Page
    {
        Stock_bl stock;
        DataSet ds;
        protected int stockCount = 0;

        void startconn()
        {
            stock = new Stock_bl();
            stock.getcon();
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["UserId"] == null)
            {
                Response.Redirect("~/Pages/Login.aspx");
                return;
            }

            int userId = 0;
            if (!int.TryParse(Session["UserId"].ToString(), out userId) || userId <= 0)
            {
                Session.Clear();
                Response.Redirect("~/Pages/Login.aspx");
                return;
            }

            if (Session["Role"] == null || Session["Role"].ToString().Trim().ToLower() != "shop")
            {
                Response.Redirect("~/Pages/Login.aspx");
                return;
            }

            fillgrid(userId);
        }

        void fillgrid(int userId)
        {
            startconn();
            ds = stock.selectByUserId(userId);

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

        protected void gvMyStock_RowCommand(object sender, GridViewCommandEventArgs e)
        {
            if (e.CommandName == "DeleteStock")
            {
                int stockId = Convert.ToInt32(e.CommandArgument);
                int userId = Convert.ToInt32(Session["UserId"]);

                startconn();
                stock.delete(stockId, userId);

                fillgrid(userId);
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
    }
}
