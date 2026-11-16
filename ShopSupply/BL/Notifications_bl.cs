using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Data.SqlClient;
using System.Data;
using System.Configuration;
using ShopSupply.DAL;

namespace ShopSupply
{
    public class Notifications_bl
    {
        SqlConnection con;
        SqlCommand cmd;
        SqlDataAdapter da;
        DataSet ds;

        string s = DBConnection.ConnectionString;

        public SqlConnection getcon()
        {
            con = new SqlConnection(s);
            con.Open();
            return con;
        }

        public void insert(int userId, string title, string msg, string cat, int relatedId)
        {
            cmd = new SqlCommand("insert into Notifications_TBL(UserId,Title,Message,Category,RelatedId,IsRead,CreatedAt) values('" + userId + "','" + title + "','" + msg + "','" + cat + "','" + relatedId + "',0,getdate())", con);
            cmd.ExecuteNonQuery();
        }

        public void insert(int userId, string title, string msg, string cat)
        {
            cmd = new SqlCommand("insert into Notifications_TBL(UserId,Title,Message,Category,IsRead,CreatedAt) values('" + userId + "','" + title + "','" + msg + "','" + cat + "',0,getdate())", con);
            cmd.ExecuteNonQuery();
        }

        public DataSet select()
        {
            da = new SqlDataAdapter("select * from Notifications_TBL order by Id desc", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public DataSet selectById(int id)
        {
            da = new SqlDataAdapter("select * from Notifications_TBL where Id='" + id + "'", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public DataSet selectByUserId(int userId)
        {
            da = new SqlDataAdapter("select * from Notifications_TBL where UserId='" + userId + "' order by Id desc", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public DataSet selectUnreadByUserId(int userId)
        {
            da = new SqlDataAdapter("select * from Notifications_TBL where UserId='" + userId + "' and IsRead=0 order by Id desc", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public DataSet selectByCategory(int userId, string cat)
        {
            da = new SqlDataAdapter("select * from Notifications_TBL where UserId='" + userId + "' and Category='" + cat + "' order by Id desc", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public void markAsRead(int id)
        {
            cmd = new SqlCommand("update Notifications_TBL set IsRead=1 where Id='" + id + "'", con);
            cmd.ExecuteNonQuery();
        }

        public void markAllAsRead(int userId)
        {
            cmd = new SqlCommand("update Notifications_TBL set IsRead=1 where UserId='" + userId + "'", con);
            cmd.ExecuteNonQuery();
        }

        public void delete(int id)
        {
            cmd = new SqlCommand("delete from Notifications_TBL where Id='" + id + "'", con);
            cmd.ExecuteNonQuery();
        }

        public void deleteReadByUserId(int userId)
        {
            cmd = new SqlCommand("delete from Notifications_TBL where UserId='" + userId + "' and IsRead=1", con);
            cmd.ExecuteNonQuery();
        }
    }
}
