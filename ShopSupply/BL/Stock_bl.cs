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
    public class Stock_bl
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

        public void insert(int userId, string pCode, string pName, string cat, string brand, string desc, int qty, string unit, decimal origPrice, decimal sellPrice, string img, string status)
        {
            cmd = new SqlCommand("insert into Stock_TBL(UserId,ProductCode,ProductName,Category,Brand,Description,Quantity,Unit,OriginalPrice,SellingPrice,Image,Status,DateListed) values(@UserId,@ProductCode,@ProductName,@Category,@Brand,@Description,@Quantity,@Unit,@OriginalPrice,@SellingPrice,@Image,@Status,getdate())", con);
            cmd.Parameters.AddWithValue("@UserId", userId);
            cmd.Parameters.AddWithValue("@ProductCode", (object)pCode ?? DBNull.Value);
            cmd.Parameters.AddWithValue("@ProductName", pName);
            cmd.Parameters.AddWithValue("@Category", cat);
            cmd.Parameters.AddWithValue("@Brand", (object)brand ?? DBNull.Value);
            cmd.Parameters.AddWithValue("@Description", (object)desc ?? DBNull.Value);
            cmd.Parameters.AddWithValue("@Quantity", qty);
            cmd.Parameters.AddWithValue("@Unit", unit);
            cmd.Parameters.AddWithValue("@OriginalPrice", origPrice);
            cmd.Parameters.AddWithValue("@SellingPrice", sellPrice);
            cmd.Parameters.AddWithValue("@Image", (object)img ?? DBNull.Value);
            cmd.Parameters.AddWithValue("@Status", (object)status ?? "Active");
            cmd.ExecuteNonQuery();
        }

        public void insert(int userId, string pName, string cat, string brand, string desc, int qty, string unit, decimal origPrice, decimal sellPrice, string img)
        {
            string pCode = "SKU-GVP-" + new Random().Next(100, 999);
            insert(userId, pCode, pName, cat, brand, desc, qty, unit, origPrice, sellPrice, img, "Active");
        }

        public DataSet select()
        {
            da = new SqlDataAdapter("select * from Stock_TBL order by Id desc", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public DataSet selectById(int id)
        {
            da = new SqlDataAdapter("select * from Stock_TBL where Id='" + id + "'", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public DataSet selectByIdAndUserId(int id, int userId)
        {
            cmd = new SqlCommand("select * from Stock_TBL where Id=@Id and UserId=@UserId", con);
            cmd.Parameters.AddWithValue("@Id", id);
            cmd.Parameters.AddWithValue("@UserId", userId);
            da = new SqlDataAdapter(cmd);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public DataSet selectByUserId(int userId)
        {
            da = new SqlDataAdapter("select * from Stock_TBL where UserId='" + userId + "' order by Id desc", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public DataSet selectByCategory(string cat)
        {
            da = new SqlDataAdapter("select * from Stock_TBL where Category='" + cat + "' and Status='Active' order by Id desc", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public void update(int id, string pCode, string pName, string cat, string brand, string desc, int qty, string unit, decimal origPrice, decimal sellPrice, string status)
        {
            cmd = new SqlCommand("update Stock_TBL set ProductCode='" + pCode + "',ProductName='" + pName + "',Category='" + cat + "',Brand='" + brand + "',Description='" + desc + "',Quantity='" + qty + "',Unit='" + unit + "',OriginalPrice='" + origPrice + "',SellingPrice='" + sellPrice + "',Status='" + status + "' where Id='" + id + "'", con);
            cmd.ExecuteNonQuery();
        }

        public void update(int id, string pCode, string pName, string cat, string brand, string desc, int qty, string unit, decimal origPrice, decimal sellPrice, string img, string status)
        {
            cmd = new SqlCommand("update Stock_TBL set ProductCode='" + pCode + "',ProductName='" + pName + "',Category='" + cat + "',Brand='" + brand + "',Description='" + desc + "',Quantity='" + qty + "',Unit='" + unit + "',OriginalPrice='" + origPrice + "',SellingPrice='" + sellPrice + "',Image='" + img + "',Status='" + status + "' where Id='" + id + "'", con);
            cmd.ExecuteNonQuery();
        }

        public void update(int id, int userId, string pCode, string pName, string cat, string brand, string desc, int qty, string unit, decimal origPrice, decimal sellPrice, string img, string status)
        {
            cmd = new SqlCommand("update Stock_TBL set ProductCode=@ProductCode, ProductName=@ProductName, Category=@Category, Brand=@Brand, Description=@Description, Quantity=@Quantity, Unit=@Unit, OriginalPrice=@OriginalPrice, SellingPrice=@SellingPrice, Image=@Image, Status=@Status where Id=@Id and UserId=@UserId", con);
            cmd.Parameters.AddWithValue("@Id", id);
            cmd.Parameters.AddWithValue("@UserId", userId);
            cmd.Parameters.AddWithValue("@ProductCode", (object)pCode ?? DBNull.Value);
            cmd.Parameters.AddWithValue("@ProductName", pName);
            cmd.Parameters.AddWithValue("@Category", cat);
            cmd.Parameters.AddWithValue("@Brand", (object)brand ?? DBNull.Value);
            cmd.Parameters.AddWithValue("@Description", (object)desc ?? DBNull.Value);
            cmd.Parameters.AddWithValue("@Quantity", qty);
            cmd.Parameters.AddWithValue("@Unit", unit);
            cmd.Parameters.AddWithValue("@OriginalPrice", origPrice);
            cmd.Parameters.AddWithValue("@SellingPrice", sellPrice);
            cmd.Parameters.AddWithValue("@Image", (object)img ?? DBNull.Value);
            cmd.Parameters.AddWithValue("@Status", (object)status ?? "Active");
            cmd.ExecuteNonQuery();
        }

        public void updateStatus(int id, string status)
        {
            cmd = new SqlCommand("update Stock_TBL set Status='" + status + "' where Id='" + id + "'", con);
            cmd.ExecuteNonQuery();
        }

        public void delete(int id)
        {
            cmd = new SqlCommand("delete from Stock_TBL where Id='" + id + "'", con);
            cmd.ExecuteNonQuery();
        }

        public void delete(int id, int userId)
        {
            cmd = new SqlCommand("delete from Stock_TBL where Id='" + id + "' and UserId='" + userId + "'", con);
            cmd.ExecuteNonQuery();
        }
    }
}
