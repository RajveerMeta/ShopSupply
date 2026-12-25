using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Data.SqlClient;
using System.Data;
using System.Configuration;

namespace ShopSupply
{
    public class Stock_bl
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
            da = new SqlDataAdapter("select * from Stock_TBL where UserId='" + userId + "' order by Id desc", con);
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

        public DataSet selectByIdAndUserId(int stockId, int userId)
        {
            da = new SqlDataAdapter("select * from Stock_TBL where Id='" + stockId + "' and UserId='" + userId + "'", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public void insert(int userId, string productCode, string productName, string category, string brand, string description, int quantity, string unit, decimal originalPrice, decimal sellingPrice, string image, string status)
        {
            cmd = new SqlCommand("insert into Stock_TBL(UserId,ProductCode,ProductName,Category,Brand,Description,Quantity,Unit,OriginalPrice,SellingPrice,Image,Status,DateListed) values('" + userId + "','" + productCode + "','" + productName + "','" + category + "','" + brand + "','" + description + "','" + quantity + "','" + unit + "','" + originalPrice + "','" + sellingPrice + "','" + image + "','" + status + "',getdate())", con);
            cmd.ExecuteNonQuery();
        }

        public void update(int stockId, int userId, string productCode, string productName, string category, string brand, string description, int quantity, string unit, decimal originalPrice, decimal sellingPrice, string image, string status)
        {
            cmd = new SqlCommand("update Stock_TBL set ProductCode='" + productCode + "',ProductName='" + productName + "',Category='" + category + "',Brand='" + brand + "',Description='" + description + "',Quantity='" + quantity + "',Unit='" + unit + "',OriginalPrice='" + originalPrice + "',SellingPrice='" + sellingPrice + "',Image='" + image + "',Status='" + status + "' where Id='" + stockId + "' and UserId='" + userId + "'", con);
            cmd.ExecuteNonQuery();
        }

        public void delete(int stockId, int userId)
        {
            cmd = new SqlCommand("delete from Stock_TBL where Id='" + stockId + "' and UserId='" + userId + "'", con);
            cmd.ExecuteNonQuery();
        }

        public DataSet selectOtherShopNeeds(int userId)
        {
            da = new SqlDataAdapter("select top 3 s.Id,s.ProductCode,s.ProductName,s.Quantity,s.Unit,s.Description,u.ShopName,u.City from Stock_TBL s inner join Users_TBL u on s.UserId=u.Id where s.UserId<>'" + userId + "' and (s.Status='Need' or s.ProductCode like 'NEED-%') order by s.Id desc", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public DataSet selectTopRecentByUserId(int userId)
        {
            da = new SqlDataAdapter("select top 3 * from Stock_TBL where UserId='" + userId + "' order by Id desc", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public DataSet selectCategorySummaryByUserId(int userId)
        {
            string sql =
                "select top 3 Category, count(*) as ItemCount, isnull(sum(Quantity*SellingPrice),0) as TotalValue, " +
                "case when (select count(*) from Stock_TBL s2 where s2.UserId='" + userId + "') > 0 " +
                "then (count(*) * 100) / (select count(*) from Stock_TBL s2 where s2.UserId='" + userId + "') " +
                "else 0 end as CategoryPercent " +
                "from Stock_TBL where UserId='" + userId + "' group by Category order by count(*) desc";

            da = new SqlDataAdapter(sql, con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public DataSet selectHomeCategories()
        {
            da = new SqlDataAdapter("select distinct top 4 Category from Stock_TBL where Status in ('Active','Need') and isnull(Category,'')<>'' order by Category", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public DataSet selectHomeFeatured()
        {
            string sql =
                "select top 3 s.Id, s.ProductCode, s.ProductName, s.Category, s.Description, s.Quantity, isnull(nullif(s.Unit,''),'units') as Unit, s.Status, " +
                "u.ShopName, isnull(nullif(u.City,''),'Bengaluru') as City " +
                "from Stock_TBL s inner join Users_TBL u on s.UserId=u.Id where s.Status in ('Active','Need') " +
                "order by case when lower(s.Status)='need' then 0 else 1 end, s.Id desc";

            da = new SqlDataAdapter(sql, con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public DataSet selectBrowseStock()
        {
            string sql =
                "select s.Id, s.ProductCode, s.ProductName, s.Category, s.Description, s.Quantity, isnull(nullif(s.Unit,''),'units') as Unit, s.SellingPrice, s.Status, " +
                "u.ShopName, isnull(nullif(u.City,''), 'Bengaluru') as City " +
                "from Stock_TBL s inner join Users_TBL u on s.UserId=u.Id where s.Status in ('Active', 'Need') " +
                "order by case when lower(s.Status)='need' then 0 else 1 end, s.Id desc";

            da = new SqlDataAdapter(sql, con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public DataSet selectActiveCities()
        {
            da = new SqlDataAdapter("select distinct LTRIM(RTRIM(City)) as CityName, LOWER(LTRIM(RTRIM(City))) as CityValue from Users_TBL where Role='Shop' and isnull(City,'')<>'' order by CityName", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public DataSet selectHomeStats()
        {
            string sql =
                "select " +
                "(select count(*) from Stock_TBL where Status in ('Active','Need')) as ListingCount, " +
                "(select count(*) from Users_TBL where Role='Shop') as ShopCount, " +
                "(select count(distinct Category) from Stock_TBL where isnull(Category,'')<>'') as CatCount, " +
                "(select count(*) from Requests_TBL) as ReqCount, " +
                "(select count(*) from Requests_TBL where Status in ('Accepted','Approved','Dispatched','Completed')) as OkCount";

            da = new SqlDataAdapter(sql, con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public DataSet selectHomeHeroMatch()
        {
            string sql =
                "select top 1 r.RequestCode, r.RequestedQty, r.Status, s.ProductName, s.Category, s.Unit, " +
                "b.ShopName as ReqShop, isnull(nullif(b.City,''),'Local') as ReqCity, " +
                "sl.ShopName as SupShop, isnull(nullif(sl.City,''),'Local') as SupCity " +
                "from Requests_TBL r " +
                "inner join Stock_TBL s on r.StockId=s.Id " +
                "inner join Users_TBL b on r.RequesterShopId=b.Id " +
                "inner join Users_TBL sl on r.SellerShopId=sl.Id " +
                "order by case when r.Status in ('Accepted','Completed') then 0 else 1 end, r.Id desc";

            da = new SqlDataAdapter(sql, con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public DataSet selectStockDetails(int userId, int stockId)
        {
            string whereClause = stockId > 0 ? ("where s.Id='" + stockId + "'") : ("where s.UserId='" + userId + "'");
            string sql =
                "select top 1 s.*, u.ShopName, u.StoreAddress, u.City, u.PostalCode, u.Phone " +
                "from Stock_TBL s inner join Users_TBL u on s.UserId=u.Id " +
                whereClause + " order by s.Id desc";

            da = new SqlDataAdapter(sql, con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public void togglePauseStatus(int stockId, int userId, string nextStatus)
        {
            string st = (nextStatus ?? "").Replace("'", "''");
            cmd = new SqlCommand("update Stock_TBL set Status='" + st + "' where Id='" + stockId + "' and UserId='" + userId + "' and Status<>'Need'", con);
            cmd.ExecuteNonQuery();
        }

        public DataSet selectShopStockSummary(int userId)
        {
            string sql =
                "select count(*) as TotalStock, " +
                "isnull(sum(case when lower(ltrim(rtrim(Status)))='reserved' then 1 else 0 end), 0) as ReservedStock, " +
                "isnull(sum(case when lower(ltrim(rtrim(Status))) not in ('reserved','need','inactive','paused') and upper(isnull(ltrim(rtrim(ProductCode)),'')) not like 'NEED-%' and Quantity>0 then 1 else 0 end), 0) as ActiveStock, " +
                "isnull(sum(case when lower(ltrim(rtrim(Status))) not in ('reserved','need','inactive','paused') and upper(isnull(ltrim(rtrim(ProductCode)),'')) not like 'NEED-%' and Quantity>0 then Quantity else 0 end), 0) as TotalAvailQty, " +
                "isnull(sum(case when DateListed >= dateadd(day, -7, getdate()) then 1 else 0 end), 0) as WeeklyAdded, " +
                "isnull(sum(case when lower(ltrim(rtrim(Status))) in ('low stock','need') or upper(isnull(ltrim(rtrim(ProductCode)),'')) like 'NEED-%' or (Quantity>0 and Quantity<=10) then 1 else 0 end), 0) as LowStockCount, " +
                "(select top 1 ProductName + ' \u2014 ' + cast(Quantity as varchar(20)) + ' ' + isnull(nullif(Unit,''),'units') from Stock_TBL s2 where s2.UserId='" + userId + "' and (lower(ltrim(rtrim(s2.Status))) in ('low stock','need') or upper(isnull(ltrim(rtrim(s2.ProductCode)),'')) like 'NEED-%' or (s2.Quantity>0 and s2.Quantity<=10)) order by s2.Id asc) as FirstLowText " +
                "from Stock_TBL where UserId='" + userId + "'";

            da = new SqlDataAdapter(sql, con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }
    }
}
