using System;
using System.Data;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace ShopSupply.Shop
{
    public partial class Notifications : Page
    {
        Notifications_bl notif;

        void startconn()
        {
            notif = new Notifications_bl();
            notif.getcon();
        }

        int getShopUserId()
        {
            if (Session["UserId"] == null || Session["Role"] == null || Session["Role"].ToString().Trim().ToLower() != "shop")
            {
                return 0;
            }

            int userId = 0;
            if (!int.TryParse(Session["UserId"].ToString(), out userId) || userId <= 0)
            {
                return 0;
            }
            return userId;
        }

        protected void Page_Load(object sender, EventArgs e)
        {
            int userId = getShopUserId();
            if (userId == 0)
            {
                Response.Redirect("~/Pages/Login.aspx");
                return;
            }

            filldata(userId);
        }

        void filldata(int userId)
        {
            startconn();
            DataSet ds = notif.selectByUserId(userId);

            int totalCount = 0;
            int unreadCount = 0;

            if (ds != null && ds.Tables.Count > 0 && ds.Tables[0].Rows.Count > 0)
            {
                totalCount = ds.Tables[0].Rows.Count;
                for (int i = 0; i < ds.Tables[0].Rows.Count; i++)
                {
                    if (ds.Tables[0].Rows[i]["IsRead"] == DBNull.Value || Convert.ToBoolean(ds.Tables[0].Rows[i]["IsRead"]) == false)
                    {
                        unreadCount++;
                    }
                }

                dlNotifications.DataSource = ds;
                dlNotifications.DataBind();
                pnlEmpty.Visible = false;
            }
            else
            {
                dlNotifications.DataSource = null;
                dlNotifications.DataBind();
                pnlEmpty.Visible = true;
            }

            litTotalCount.Text = totalCount.ToString();
            litUnreadCount.Text = unreadCount.ToString();
        }

        protected void dlNotifications_ItemCommand(object source, DataListCommandEventArgs e)
        {
            int userId = getShopUserId();
            if (userId == 0)
            {
                Response.Redirect("~/Pages/Login.aspx");
                return;
            }

            if (e.CommandName == "MarkRead")
            {
                int notifId = 0;
                if (int.TryParse(e.CommandArgument.ToString(), out notifId) && notifId > 0)
                {
                    startconn();
                    notif.markRead(notifId, userId);
                    filldata(userId);
                    ShowMessage("Notification marked as read.", true);
                }
            }
        }

        protected void btnMarkAllRead_Click(object sender, EventArgs e)
        {
            int userId = getShopUserId();
            if (userId == 0)
            {
                Response.Redirect("~/Pages/Login.aspx");
                return;
            }

            startconn();
            notif.markAllRead(userId);
            filldata(userId);
            ShowMessage("All notifications marked as read.", true);
        }

        protected void btnClearRead_Click(object sender, EventArgs e)
        {
            int userId = getShopUserId();
            if (userId == 0)
            {
                Response.Redirect("~/Pages/Login.aspx");
                return;
            }

            startconn();
            notif.deleteRead(userId);
            filldata(userId);
            ShowMessage("Read notifications cleared.", true);
        }

        void ShowMessage(string msg, bool isSuccess)
        {
            pnlMessage.Visible = true;
            litMessage.Text = Server.HtmlEncode(msg);
            pnlMessage.CssClass = isSuccess ? "shop-alert shop-alert-success" : "shop-alert shop-alert-error";
        }
    }
}
