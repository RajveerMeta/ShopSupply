using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Data.SqlClient;
using System.Data;
using System.Configuration;

namespace ShopSupply
{
    public class Admin_bl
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

        public int selectPendingShopCount()
        {
            cmd = new SqlCommand("select count(*) from Users_TBL where Role='Shop' and VerificationStatus='Pending'", con);
            return Convert.ToInt32(cmd.ExecuteScalar());
        }

        public int selectDisputedRequestCount()
        {
            cmd = new SqlCommand("select count(*) from Requests_TBL where Status in ('Disputed','Declined','Rejected')", con);
            return Convert.ToInt32(cmd.ExecuteScalar());
        }

        public DataSet selectDashboardStats()
        {
            string sql =
                "select " +
                "(select count(*) from Users_TBL where Role='Shop' and VerificationStatus='Verified') as VerifiedShops, " +
                "(select count(*) from Stock_TBL where Status='Need' or (Status='Active' and ProductCode like 'NEED-%')) as ActiveNeeds, " +
                "(select count(*) from Stock_TBL where Status='Need' and (Description like '%Urgent%' or ProductCode like 'NEED-%')) as UrgentNeeds, " +
                "(select count(*) from Stock_TBL where Status='Active' and ProductCode not like 'NEED-%') as SurplusListings, " +
                "(select count(*) from Categories_TBL where IsActive=1) as ActiveCategories, " +
                "(select count(*) from Requests_TBL) as TotalRequests, " +
                "(select count(*) from Requests_TBL where Status in ('Accepted','Approved','Dispatched','Completed','Resolved')) as FulfilledRequests";

            da = new SqlDataAdapter(sql, con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public DataSet selectRecentShops()
        {
            string sql =
                "select top 6 Id, ShopName, isnull(nullif(City,''),'Local Area') as City, " +
                "isnull(nullif(GSTIN,''),'Not Submitted') as GSTIN, isnull(nullif(VerificationStatus,''),'Pending') as VerificationStatus " +
                "from Users_TBL where Role='Shop' order by case when VerificationStatus='Pending' then 0 else 1 end, Id desc";

            da = new SqlDataAdapter(sql, con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public DataSet selectLiveMatches()
        {
            string sql =
                "select top 4 r.Id, r.RequestCode, r.RequestedQty, r.Status, s.ProductName, s.Unit, " +
                "b.ShopName as RequesterShop, isnull(nullif(b.City,''),'Local Area') as RequesterCity, sl.ShopName as SellerShop " +
                "from Requests_TBL r inner join Stock_TBL s on r.StockId=s.Id inner join Users_TBL b on r.RequesterShopId=b.Id " +
                "inner join Users_TBL sl on r.SellerShopId=sl.Id order by r.Id desc";

            da = new SqlDataAdapter(sql, con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public DataSet selectAllShops()
        {
            string sql =
                "select u.Id, u.ShopName, u.OwnerName, isnull(nullif(u.Phone,''), u.Email) as Contact, " +
                "isnull(nullif(u.City,''),'Not Updated') as City, isnull(nullif(u.GSTIN,''),'Not Provided') as GSTIN, " +
                "isnull(nullif(u.VerificationStatus,''),'Pending') as VerificationStatus, " +
                "(select count(*) from Connections_TBL c where (c.ShopAId=u.Id or c.ShopBId=u.Id) and c.Status='Active') as ConnectedCount " +
                "from Users_TBL u where u.Role='Shop' order by case when u.VerificationStatus='Pending' then 0 when u.VerificationStatus='Verified' then 1 else 2 end, u.Id desc";

            da = new SqlDataAdapter(sql, con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public void updateShopStatus(int shopId, string verificationStatus, int isOpenForTrade)
        {
            string vs = (verificationStatus ?? "").Replace("'", "''");
            cmd = new SqlCommand("update Users_TBL set VerificationStatus='" + vs + "', IsOpenForTrade='" + isOpenForTrade + "' where Id='" + shopId + "' and Role='Shop'", con);
            cmd.ExecuteNonQuery();
        }

        public DataSet selectAllConnections()
        {
            string sql =
                "select c.Id, c.ConnCode, c.Cluster, c.Status, a.ShopName as ShopA, b.ShopName as ShopB, " +
                "(select count(*) from Requests_TBL r where ((r.RequesterShopId=c.ShopAId and r.SellerShopId=c.ShopBId) or (r.RequesterShopId=c.ShopBId and r.SellerShopId=c.ShopAId)) and r.Status in ('Accepted','Approved','Dispatched','Completed','Resolved')) as ExchangesCount " +
                "from Connections_TBL c inner join Users_TBL a on c.ShopAId=a.Id inner join Users_TBL b on c.ShopBId=b.Id order by c.Id desc";

            da = new SqlDataAdapter(sql, con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public void updateConnectionStatus(int connId, string status)
        {
            string st = (status ?? "").Replace("'", "''");
            cmd = new SqlCommand("update Connections_TBL set Status='" + st + "' where Id='" + connId + "'", con);
            cmd.ExecuteNonQuery();
        }

        public DataSet selectAllListings()
        {
            string sql =
                "select s.Id, s.ProductCode, s.ProductName, s.Category, s.Quantity, isnull(nullif(s.Unit,''),'units') as Unit, isnull(nullif(ltrim(rtrim(s.Status)),''),'Active') as Status, s.DateListed, " +
                "u.ShopName, isnull(nullif(u.City,''),'Local Area') as City " +
                "from Stock_TBL s inner join Users_TBL u on s.UserId=u.Id order by s.Id desc";

            da = new SqlDataAdapter(sql, con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public DataSet selectListingById(int stockId)
        {
            da = new SqlDataAdapter("select Id, ProductCode, ProductName, Status from Stock_TBL where Id='" + stockId + "'", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public void updateListingStatus(int stockId, string status)
        {
            string st = (status ?? "").Replace("'", "''");
            cmd = new SqlCommand("update Stock_TBL set Status='" + st + "' where Id='" + stockId + "'", con);
            cmd.ExecuteNonQuery();
        }

        public DataSet selectAllRequests()
        {
            string sql =
                "select r.Id, r.RequestCode, r.RequestedQty, r.Status, r.UpdatedAt, s.ProductName, s.Unit, " +
                "b.ShopName as RequestingShop, sl.ShopName as SupplyingShop " +
                "from Requests_TBL r inner join Stock_TBL s on r.StockId=s.Id inner join Users_TBL b on r.RequesterShopId=b.Id " +
                "inner join Users_TBL sl on r.SellerShopId=sl.Id order by r.Id desc";

            da = new SqlDataAdapter(sql, con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public void updateRequestStatus(int reqId, string status)
        {
            string st = (status ?? "").Replace("'", "''");
            cmd = new SqlCommand("update Requests_TBL set Status='" + st + "', UpdatedAt=getdate() where Id='" + reqId + "'", con);
            cmd.ExecuteNonQuery();
        }

        public DataSet selectAllCategories()
        {
            string sql =
                "select c.Id, c.Name, c.DefaultUnit, c.Threshold, c.IsActive, " +
                "(select count(*) from Stock_TBL s where s.Category=c.Name) as ListingCount " +
                "from Categories_TBL c order by c.Id asc";

            da = new SqlDataAdapter(sql, con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public DataSet selectCategoryById(int catId)
        {
            da = new SqlDataAdapter("select Id, Name, DefaultUnit, Threshold, IsActive from Categories_TBL where Id='" + catId + "'", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public void insertCategory(string name, string defaultUnit, int threshold, bool isActive)
        {
            string nm = (name ?? "").Replace("'", "''");
            string unit = (defaultUnit ?? "").Replace("'", "''");
            int act = isActive ? 1 : 0;
            cmd = new SqlCommand("insert into Categories_TBL(Name, DefaultUnit, Threshold, IsActive) values('" + nm + "', '" + unit + "', '" + threshold + "', '" + act + "')", con);
            cmd.ExecuteNonQuery();
        }

        public void updateCategory(int catId, string name, string defaultUnit, int threshold, bool isActive)
        {
            string nm = (name ?? "").Replace("'", "''");
            string unit = (defaultUnit ?? "").Replace("'", "''");
            int act = isActive ? 1 : 0;
            cmd = new SqlCommand("update Categories_TBL set Name='" + nm + "', DefaultUnit='" + unit + "', Threshold='" + threshold + "', IsActive='" + act + "' where Id='" + catId + "'", con);
            cmd.ExecuteNonQuery();
        }

        public void toggleCategory(int catId)
        {
            cmd = new SqlCommand("update Categories_TBL set IsActive = case when IsActive=1 then 0 else 1 end where Id='" + catId + "'", con);
            cmd.ExecuteNonQuery();
        }

        public DataSet selectReportCities()
        {
            da = new SqlDataAdapter("select distinct LTRIM(RTRIM(City)) as City from Users_TBL where Role='Shop' and isnull(City,'')<>'' order by City", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public DataSet selectReportCategories()
        {
            da = new SqlDataAdapter("select distinct Name as Category from Categories_TBL union select distinct Category from Stock_TBL where isnull(Category,'')<>'' order by Category", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public DataSet selectReportSummary(int days, string area, string category)
        {
            string safeArea = (area ?? "").Replace("'", "''");
            string safeCat = (category ?? "").Replace("'", "''");

            string sql =
                "select s.ProductName as ItemName, s.Category, isnull(nullif(u.City,''),'Local Area') as Area, " +
                "count(r.Id) as NeedsCount, " +
                "sum(case when r.Status in ('Accepted','Approved','Dispatched','Completed','Resolved') then 1 else 0 end) as FulfilledCount, " +
                "case when count(case when r.Status in ('Accepted','Approved','Dispatched','Completed','Resolved') then 1 end) = 0 then 'N/A' " +
                "else cast(isnull(avg(case when r.Status in ('Accepted','Approved','Dispatched','Completed','Resolved') then datediff(minute, r.CreatedAt, r.UpdatedAt) end), 0) as varchar(20)) + ' mins' end as AvgAcceptTime " +
                "from Stock_TBL s " +
                "inner join Users_TBL u on s.UserId=u.Id " +
                "left join Requests_TBL r on r.StockId=s.Id and r.CreatedAt >= dateadd(day, -" + days + ", getdate()) " +
                "where ('" + safeArea + "'='' or isnull(u.City,'')='" + safeArea + "') " +
                "and ('" + safeCat + "'='' or s.Category='" + safeCat + "') " +
                "group by s.ProductName, s.Category, isnull(nullif(u.City,''),'Local Area') " +
                "order by NeedsCount desc, FulfilledCount desc, s.ProductName asc";

            da = new SqlDataAdapter(sql, con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public DataSet selectTopRequestedItem()
        {
            string sql =
                "select top 1 s.ProductName, count(r.Id) as ReqCount, " +
                "sum(case when r.Status in ('Accepted','Approved','Dispatched','Completed','Resolved') then 1 else 0 end) as FulfilledCount " +
                "from Stock_TBL s left join Requests_TBL r on r.StockId=s.Id " +
                "group by s.ProductName order by ReqCount desc, FulfilledCount desc";

            da = new SqlDataAdapter(sql, con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public DataSet selectTopSupplyingShop()
        {
            string sql =
                "select top 1 u.ShopName, u.Rating, count(r.Id) as FulfilledCount " +
                "from Users_TBL u inner join Requests_TBL r on r.SellerShopId=u.Id " +
                "where r.Status in ('Accepted','Approved','Dispatched','Completed','Resolved') " +
                "group by u.ShopName, u.Rating order by FulfilledCount desc, u.Rating desc";

            da = new SqlDataAdapter(sql, con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public int selectAverageAcceptanceMinutes()
        {
            cmd = new SqlCommand("select isnull(avg(datediff(minute, CreatedAt, UpdatedAt)), 0) from Requests_TBL where Status in ('Accepted','Approved','Dispatched','Completed','Resolved')", con);
            return Convert.ToInt32(cmd.ExecuteScalar());
        }

        public DataSet selectPlatformSettings()
        {
            da = new SqlDataAdapter("select top 1 Id, RequireGstin, ManualApproval, DefaultRadiusKm, AutoExpiryDays, BroadcastAlerts, UpdatedAt from PlatformSettings_TBL where Id=1", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public void updatePlatformSettings(bool requireGstin, bool manualApproval, int defaultRadiusKm, int autoExpiryDays, bool broadcastAlerts)
        {
            int gst = requireGstin ? 1 : 0;
            int man = manualApproval ? 1 : 0;
            int bc = broadcastAlerts ? 1 : 0;

            string sql =
                "if exists (select 1 from PlatformSettings_TBL where Id=1) " +
                "update PlatformSettings_TBL set RequireGstin='" + gst + "', ManualApproval='" + man + "', DefaultRadiusKm='" + defaultRadiusKm + "', AutoExpiryDays='" + autoExpiryDays + "', BroadcastAlerts='" + bc + "', UpdatedAt=getdate() where Id=1 " +
                "else " +
                "insert into PlatformSettings_TBL(Id, RequireGstin, ManualApproval, DefaultRadiusKm, AutoExpiryDays, BroadcastAlerts, UpdatedAt) values(1, '" + gst + "', '" + man + "', '" + defaultRadiusKm + "', '" + autoExpiryDays + "', '" + bc + "', getdate())";

            cmd = new SqlCommand(sql, con);
            cmd.ExecuteNonQuery();
        }
    }
}
