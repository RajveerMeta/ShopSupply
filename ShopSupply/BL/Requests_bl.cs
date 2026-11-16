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
    public class Requests_bl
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

        public void insert(string reqCode, int stockId, int requesterId, int sellerId, int qty, decimal unitRate, decimal totalAmt, string msg, string pickupTime)
        {
            cmd = new SqlCommand("insert into Requests_TBL(RequestCode,StockId,RequesterShopId,SellerShopId,RequestedQty,UnitRate,OfferedAmount,Status,BuyerMessage,PickupTime,CreatedAt,UpdatedAt) values('" + reqCode + "','" + stockId + "','" + requesterId + "','" + sellerId + "','" + qty + "','" + unitRate + "','" + totalAmt + "','Pending','" + msg + "','" + pickupTime + "',getdate(),getdate())", con);
            cmd.ExecuteNonQuery();
        }

        public void insert(int stockId, int requesterId, int sellerId, int qty, decimal unitRate, string msg, string pickupTime)
        {
            string reqCode = "REQ-" + new Random().Next(1000, 9999);
            decimal totalAmt = qty * unitRate;
            cmd = new SqlCommand("insert into Requests_TBL(RequestCode,StockId,RequesterShopId,SellerShopId,RequestedQty,UnitRate,OfferedAmount,Status,BuyerMessage,PickupTime,CreatedAt,UpdatedAt) values('" + reqCode + "','" + stockId + "','" + requesterId + "','" + sellerId + "','" + qty + "','" + unitRate + "','" + totalAmt + "','Pending','" + msg + "','" + pickupTime + "',getdate(),getdate())", con);
            cmd.ExecuteNonQuery();
        }

        public DataSet select()
        {
            da = new SqlDataAdapter("select * from Requests_TBL order by Id desc", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public DataSet selectById(int id)
        {
            da = new SqlDataAdapter("select r.*, s.ProductName, s.ProductCode, s.Category, s.Unit, req.ShopName as RequesterName, req.OwnerName as RequesterOwner, req.Phone as RequesterPhone, req.StoreAddress as RequesterAddress, req.City as RequesterCity, req.Rating as RequesterRating, sel.ShopName as SellerName, sel.OwnerName as SellerOwner, sel.Phone as SellerPhone, sel.StoreAddress as SellerAddress, sel.City as SellerCity, sel.Rating as SellerRating from Requests_TBL r inner join Stock_TBL s on r.StockId = s.Id inner join Users_TBL req on r.RequesterShopId = req.Id inner join Users_TBL sel on r.SellerShopId = sel.Id where r.Id='" + id + "'", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public DataSet selectByCode(string reqCode)
        {
            da = new SqlDataAdapter("select r.*, s.ProductName, s.ProductCode, s.Category, s.Unit, req.ShopName as RequesterName, req.OwnerName as RequesterOwner, req.Phone as RequesterPhone, req.StoreAddress as RequesterAddress, req.City as RequesterCity, req.Rating as RequesterRating, sel.ShopName as SellerName, sel.OwnerName as SellerOwner, sel.Phone as SellerPhone, sel.StoreAddress as SellerAddress, sel.City as SellerCity, sel.Rating as SellerRating from Requests_TBL r inner join Stock_TBL s on r.StockId = s.Id inner join Users_TBL req on r.RequesterShopId = req.Id inner join Users_TBL sel on r.SellerShopId = sel.Id where r.RequestCode='" + reqCode + "'", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public DataSet selectIncomingBySeller(int sellerId)
        {
            da = new SqlDataAdapter("select r.*, s.ProductName, s.ProductCode, s.Category, s.Unit, u.ShopName as RequesterName, u.City as RequesterLocation, u.Rating as RequesterRating from Requests_TBL r inner join Stock_TBL s on r.StockId = s.Id inner join Users_TBL u on r.RequesterShopId = u.Id where r.SellerShopId='" + sellerId + "' order by r.Id desc", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public DataSet selectOutgoingByRequester(int requesterId)
        {
            da = new SqlDataAdapter("select r.*, s.ProductName, s.ProductCode, s.Category, s.Unit, u.ShopName as SellerName, u.City as SellerLocation, u.Rating as SellerRating from Requests_TBL r inner join Stock_TBL s on r.StockId = s.Id inner join Users_TBL u on r.SellerShopId = u.Id where r.RequesterShopId='" + requesterId + "' order by r.Id desc", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public DataSet selectByStockId(int stockId)
        {
            da = new SqlDataAdapter("select * from Requests_TBL where StockId='" + stockId + "' order by Id desc", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public void updateStatus(int id, string status)
        {
            cmd = new SqlCommand("update Requests_TBL set Status='" + status + "', UpdatedAt=getdate() where Id='" + id + "'", con);
            cmd.ExecuteNonQuery();
        }

        public void updateStatus(string reqCode, string status)
        {
            cmd = new SqlCommand("update Requests_TBL set Status='" + status + "', UpdatedAt=getdate() where RequestCode='" + reqCode + "'", con);
            cmd.ExecuteNonQuery();
        }

        public void acceptRequest(int id, string gatePass, string sellerNote)
        {
            cmd = new SqlCommand("update Requests_TBL set Status='Accepted', GatePassCode='" + gatePass + "', SellerNote='" + sellerNote + "', UpdatedAt=getdate() where Id='" + id + "'", con);
            cmd.ExecuteNonQuery();
        }

        public void declineRequest(int id, string sellerNote)
        {
            cmd = new SqlCommand("update Requests_TBL set Status='Declined', SellerNote='" + sellerNote + "', UpdatedAt=getdate() where Id='" + id + "'", con);
            cmd.ExecuteNonQuery();
        }

        public void counterOffer(int id, decimal newUnitRate, string sellerNote)
        {
            cmd = new SqlCommand("update Requests_TBL set Status='Countered', UnitRate='" + newUnitRate + "', OfferedAmount=(RequestedQty * " + newUnitRate + "), SellerNote='" + sellerNote + "', UpdatedAt=getdate() where Id='" + id + "'", con);
            cmd.ExecuteNonQuery();
        }

        public void delete(int id)
        {
            cmd = new SqlCommand("delete from Requests_TBL where Id='" + id + "'", con);
            cmd.ExecuteNonQuery();
        }
    }
}
