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
    public class Users_bl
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

        public void insert(string shopNm, string ownerNm, string em, string pwd, string ph)
        {
            cmd = new SqlCommand("insert into Users_TBL(ShopName,OwnerName,Email,Password,Phone) values('" + shopNm + "','" + ownerNm + "','" + em + "','" + pwd + "','" + ph + "')", con);
            cmd.ExecuteNonQuery();
        }

        public void insert(string ownerNm, string em, string pwd)
        {
            cmd = new SqlCommand("insert into Users_TBL(ShopName,OwnerName,Email,Password) values('" + ownerNm + "','" + ownerNm + "','" + em + "','" + pwd + "')", con);
            cmd.ExecuteNonQuery();
        }

        public DataSet select()
        {
            da = new SqlDataAdapter("select * from Users_TBL", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public DataSet selectById(int id)
        {
            da = new SqlDataAdapter("select * from Users_TBL where Id='" + id + "'", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public DataSet login(string em, string pwd)
        {
            da = new SqlDataAdapter("select * from Users_TBL where Email='" + em + "' and Password='" + pwd + "'", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public DataSet selectByEmail(string em)
        {
            da = new SqlDataAdapter("select * from Users_TBL where Email='" + em + "'", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public void update(int id, string shopNm, string ownerNm, string ph, string desig, string bType, string gstin, string tradeLic, string addr, string ct, string pin)
        {
            cmd = new SqlCommand("update Users_TBL set ShopName='" + shopNm + "',OwnerName='" + ownerNm + "',Phone='" + ph + "',Designation='" + desig + "',BusinessType='" + bType + "',GSTIN='" + gstin + "',TradeLicense='" + tradeLic + "',StoreAddress='" + addr + "',City='" + ct + "',PostalCode='" + pin + "' where Id='" + id + "'", con);
            cmd.ExecuteNonQuery();
        }

        public void updateSettings(int id, int isOpen, decimal minAmt, decimal autoThreshold)
        {
            cmd = new SqlCommand("update Users_TBL set IsOpenForTrade='" + isOpen + "',MinExchangeAmount='" + minAmt + "',AutoAcceptThreshold='" + autoThreshold + "' where Id='" + id + "'", con);
            cmd.ExecuteNonQuery();
        }

        public void delete(int id)
        {
            cmd = new SqlCommand("delete from Users_TBL where Id='" + id + "'", con);
            cmd.ExecuteNonQuery();
        }
    }
}
