using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Data.SqlClient;
using System.Data;
using System.Configuration;
using System.Globalization;

namespace ShopSupply
{
    public class Requests_bl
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

        public DataSet selectIncomingBySellerId(int sellerShopId)
        {
            da = new SqlDataAdapter("select r.Id,r.RequestCode,r.StockId,r.RequestedQty,r.UnitRate,r.OfferedAmount,r.Status,r.CreatedAt,s.ProductCode,s.ProductName,s.Unit,u.ShopName as RequesterName,u.City as RequesterCity,u.Rating as RequesterRating from Requests_TBL r inner join Stock_TBL s on r.StockId=s.Id inner join Users_TBL u on r.RequesterShopId=u.Id where r.SellerShopId='" + sellerShopId + "' order by r.Id desc", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public DataSet selectTopIncomingBySellerId(int sellerShopId)
        {
            string sql =
                "select top 5 r.Id, r.RequestCode, r.StockId, r.RequestedQty, r.UnitRate, r.OfferedAmount, r.Status, r.CreatedAt, " +
                "s.ProductCode, s.ProductName, s.Unit, u.ShopName as RequesterName, u.City as RequesterCity, u.Rating as RequesterRating " +
                "from Requests_TBL r inner join Stock_TBL s on r.StockId=s.Id inner join Users_TBL u on r.RequesterShopId=u.Id " +
                "where r.SellerShopId='" + sellerShopId + "' order by r.Id desc";

            da = new SqlDataAdapter(sql, con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public DataSet selectOutgoingByRequesterId(int requesterShopId)
        {
            da = new SqlDataAdapter("select r.Id,r.RequestCode,r.StockId,r.RequestedQty,r.UnitRate,r.OfferedAmount,r.Status,r.CreatedAt,s.ProductCode,s.ProductName,s.Unit,u.ShopName as SellerName from Requests_TBL r inner join Stock_TBL s on r.StockId=s.Id inner join Users_TBL u on r.SellerShopId=u.Id where r.RequesterShopId='" + requesterShopId + "' order by r.Id desc", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public DataSet selectPendingFulfillBanner(int sellerShopId)
        {
            string sql =
                "select top 1 r.RequestCode, r.RequestedQty, s.ProductName, s.Unit, u.ShopName, u.City " +
                "from Requests_TBL r inner join Stock_TBL s on r.StockId=s.Id inner join Users_TBL u on r.RequesterShopId=u.Id " +
                "where r.SellerShopId='" + sellerShopId + "' and r.Status='Pending' order by r.Id desc";
            da = new SqlDataAdapter(sql, con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public DataSet selectIncomingGrid(int sellerShopId)
        {
            string sql =
                "select r.RequestCode, r.CreatedAt, r.RequestedQty, r.OfferedAmount, r.UnitRate, r.Status, " +
                "s.ProductName, isnull(s.ProductCode, r.RequestCode) as ProductCode, s.Unit, s.Status as StockStatus, " +
                "u.ShopName as RequesterName, isnull(nullif(u.City, ''), 'Local Shop') as RequesterCity, u.Rating as RequesterRating " +
                "from Requests_TBL r inner join Stock_TBL s on r.StockId=s.Id inner join Users_TBL u on r.RequesterShopId=u.Id " +
                "where r.SellerShopId='" + sellerShopId + "' order by r.Id desc";

            da = new SqlDataAdapter(sql, con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public DataSet selectOutgoingGrid(int requesterShopId)
        {
            string sql =
                "select r.RequestCode, r.CreatedAt, r.RequestedQty, r.OfferedAmount, r.UnitRate, r.Status, " +
                "s.ProductName, isnull(s.ProductCode, r.RequestCode) as ProductCode, s.Unit, s.Status as StockStatus, " +
                "u.ShopName as SellerName, isnull(nullif(u.City, ''), 'Local Shop') as SellerCity, u.Rating as SellerRating " +
                "from Requests_TBL r inner join Stock_TBL s on r.StockId=s.Id inner join Users_TBL u on r.SellerShopId=u.Id " +
                "where r.RequesterShopId='" + requesterShopId + "' order by r.Id desc";

            da = new SqlDataAdapter(sql, con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public void updateStatusByCode(string reqCode, int sellerShopId, string status)
        {
            string safeCode = (reqCode ?? "").Replace("'", "''");
            string safeStatus = (status ?? "").Replace("'", "''");
            cmd = new SqlCommand("update Requests_TBL set Status='" + safeStatus + "', UpdatedAt=getdate() where RequestCode='" + safeCode + "' and SellerShopId='" + sellerShopId + "'", con);
            cmd.ExecuteNonQuery();
        }

        public DataSet selectRequestDetails(int userId, int reqId, string reqCode)
        {
            string whereExtra = "";
            if (reqId > 0)
            {
                whereExtra = " and r.Id='" + reqId + "'";
            }
            else if (!string.IsNullOrEmpty(reqCode))
            {
                whereExtra = " and r.RequestCode='" + reqCode.Replace("'", "''") + "'";
            }

            string sql =
                "select top 1 r.*, " +
                "s.ProductCode, s.ProductName, s.Category, s.Quantity as StockQty, s.Unit, s.SellingPrice, " +
                "b.ShopName as BuyerShop, b.OwnerName as BuyerOwner, b.StoreAddress as BuyerAddr, b.City as BuyerCity, b.GSTIN as BuyerGstin, b.Phone as BuyerPhone, b.Rating as BuyerRating, " +
                "sl.ShopName as SellerShop, sl.OwnerName as SellerOwner, sl.StoreAddress as SellerAddr, sl.City as SellerCity, sl.GSTIN as SellerGstin, sl.Phone as SellerPhone, sl.Rating as SellerRating " +
                "from Requests_TBL r " +
                "inner join Stock_TBL s on r.StockId=s.Id " +
                "inner join Users_TBL b on r.RequesterShopId=b.Id " +
                "inner join Users_TBL sl on r.SellerShopId=sl.Id " +
                "where (r.SellerShopId='" + userId + "' or r.RequesterShopId='" + userId + "')" + whereExtra + " order by r.Id desc";

            da = new SqlDataAdapter(sql, con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public int updateStatusById(int reqId, int sellerShopId, string newStatus, bool issueGatePass)
        {
            string safeStatus = (newStatus ?? "").Replace("'", "''");
            string sql = "update Requests_TBL set Status='" + safeStatus + "', UpdatedAt=getdate()";
            if (issueGatePass)
            {
                string gp = "GP-" + (1000 + reqId);
                sql += ", GatePassCode=case when isnull(GatePassCode,'')='' then '" + gp + "' else GatePassCode end";
            }
            sql += " where Id='" + reqId + "' and SellerShopId='" + sellerShopId + "'";

            cmd = new SqlCommand(sql, con);
            return cmd.ExecuteNonQuery();
        }

        public int updateCounterOffer(int reqId, int sellerShopId, decimal newRate, decimal newTotal, string note)
        {
            string safeNote = (note ?? "").Replace("'", "''");
            string rateStr = newRate.ToString("0.00", CultureInfo.InvariantCulture);
            string totalStr = newTotal.ToString("0.00", CultureInfo.InvariantCulture);

            cmd = new SqlCommand("update Requests_TBL set UnitRate='" + rateStr + "', OfferedAmount='" + totalStr + "', SellerNote='" + safeNote + "', UpdatedAt=getdate() where Id='" + reqId + "' and SellerShopId='" + sellerShopId + "'", con);
            return cmd.ExecuteNonQuery();
        }

        public int selectNextRequestId()
        {
            cmd = new SqlCommand("select isnull(max(Id), 0) + 1 from Requests_TBL", con);
            return Convert.ToInt32(cmd.ExecuteScalar());
        }

        public void insertRequest(string reqCode, int stockId, int requesterShopId, int sellerShopId, int qty, decimal unitRate, decimal totalAmt, string status, string buyerMsg, string pickupTime, string gatePass, string sellerNote)
        {
            string sql =
                "insert into Requests_TBL(RequestCode,StockId,RequesterShopId,SellerShopId,RequestedQty,UnitRate,OfferedAmount,Status,BuyerMessage,PickupTime,GatePassCode,SellerNote,CreatedAt,UpdatedAt) " +
                "values('" + reqCode.Replace("'", "''") + "','" + stockId + "','" + requesterShopId + "','" + sellerShopId + "','" + qty + "','" + unitRate.ToString("0.00", CultureInfo.InvariantCulture) + "','" + totalAmt.ToString("0.00", CultureInfo.InvariantCulture) + "','" + status.Replace("'", "''") + "','" + (buyerMsg ?? "").Replace("'", "''") + "','" + (pickupTime ?? "").Replace("'", "''") + "','" + (gatePass ?? "").Replace("'", "''") + "','" + (sellerNote ?? "").Replace("'", "''") + "',getdate(),getdate())";
            cmd = new SqlCommand(sql, con);
            cmd.ExecuteNonQuery();
        }

        public int countByStockId(int stockId)
        {
            cmd = new SqlCommand("select count(*) from Requests_TBL where StockId='" + stockId + "'", con);
            return Convert.ToInt32(cmd.ExecuteScalar());
        }

        public DataSet selectTopOffersByStockId(int stockId)
        {
            string sql =
                "select top 3 r.RequestCode, r.RequestedQty, r.UnitRate, r.Status, u.ShopName " +
                "from Requests_TBL r inner join Users_TBL u on r.RequesterShopId=u.Id " +
                "where r.StockId='" + stockId + "' order by r.Id desc";
            da = new SqlDataAdapter(sql, con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public DataSet selectShopRequestSummary(int userId)
        {
            string sql =
                "select " +
                "isnull(sum(case when SellerShopId='" + userId + "' then 1 else 0 end), 0) as IncomingCount, " +
                "isnull(sum(case when RequesterShopId='" + userId + "' then 1 else 0 end), 0) as OutgoingCount, " +
                "isnull(sum(case when SellerShopId='" + userId + "' and lower(ltrim(rtrim(Status)))='pending' then 1 else 0 end), 0) as IncomingPending, " +
                "isnull(sum(case when RequesterShopId='" + userId + "' and lower(ltrim(rtrim(Status)))='pending' then 1 else 0 end), 0) as OutgoingPending, " +
                "isnull(sum(case when lower(ltrim(rtrim(Status))) in ('accepted','approved','dispatched','completed') then 1 else 0 end), 0) as ApprovedCount, " +
                "isnull(sum(case when lower(ltrim(rtrim(Status))) in ('declined','rejected') then 1 else 0 end), 0) as RejectedCount, " +
                "isnull(sum(case when lower(ltrim(rtrim(Status))) in ('completed','accepted') then 1 else 0 end), 0) as CompletedCount, " +
                "isnull(sum(case when lower(ltrim(rtrim(Status))) in ('completed','accepted') then OfferedAmount else 0 end), 0) as CompletedAmount " +
                "from Requests_TBL where SellerShopId='" + userId + "' or RequesterShopId='" + userId + "'";

            da = new SqlDataAdapter(sql, con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }
    }
}
