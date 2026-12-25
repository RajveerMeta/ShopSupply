using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Data.SqlClient;
using System.Data;
using System.Configuration;

namespace ShopSupply
{
    public class Notifications_bl
    {
        SqlConnection con;
        SqlCommand cmd;
        SqlDataAdapter da;
        DataSet ds;

        string s = ConfigurationManager.ConnectionStrings["db"].ConnectionString;

        public SqlConnection getcon()
        {
            con = new SqlConnection(s);
            con.Open();
            return con;
        }

        public DataSet selectByUserId(int userId)
        {
            da = new SqlDataAdapter("select Id, UserId, Title, Message, Category, RelatedId, IsRead, CreatedAt from Notifications_TBL where UserId='" + userId + "' order by Id desc", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public DataSet selectTopByUserId(int userId)
        {
            da = new SqlDataAdapter("select top 3 Id,UserId,Title,Message,Category,RelatedId,IsRead,CreatedAt from Notifications_TBL where UserId='" + userId + "' order by Id desc", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public void markRead(int notifId, int userId)
        {
            cmd = new SqlCommand("update Notifications_TBL set IsRead=1 where Id='" + notifId + "' and UserId='" + userId + "'", con);
            cmd.ExecuteNonQuery();
        }

        public void markAllRead(int userId)
        {
            cmd = new SqlCommand("update Notifications_TBL set IsRead=1 where UserId='" + userId + "'", con);
            cmd.ExecuteNonQuery();
        }

        public void deleteRead(int userId)
        {
            cmd = new SqlCommand("delete from Notifications_TBL where UserId='" + userId + "' and IsRead=1", con);
            cmd.ExecuteNonQuery();
        }

        public int selectUnreadCount(int userId)
        {
            cmd = new SqlCommand("select count(*) from Notifications_TBL where UserId='" + userId + "' and IsRead=0", con);
            return Convert.ToInt32(cmd.ExecuteScalar());
        }

        public void insertNotification(int userId, string title, string message, string category, int relatedId)
        {
            string sql =
                "insert into Notifications_TBL(UserId,Title,Message,Category,RelatedId,IsRead,CreatedAt) " +
                "values('" + userId + "','" + (title ?? "").Replace("'", "''") + "','" + (message ?? "").Replace("'", "''") + "','" + (category ?? "").Replace("'", "''") + "','" + relatedId + "',0,getdate())";
            cmd = new SqlCommand(sql, con);
            cmd.ExecuteNonQuery();
        }
    }
}
