using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Data.SqlClient;
using System.Data;
using System.Configuration;
using System.Security.Cryptography;
using System.Text;
using System.Globalization;

namespace ShopSupply
{
    public class Users_bl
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

        private string hashPassword(string password)
        {
            using (SHA256 sha = SHA256.Create())
            {
                byte[] bytes = sha.ComputeHash(Encoding.UTF8.GetBytes(password));
                StringBuilder sb = new StringBuilder();
                for (int i = 0; i < bytes.Length; i++)
                {
                    sb.Append(bytes[i].ToString("x2"));
                }
                return sb.ToString();
            }
        }

        public void insert(string shopName, string ownerName, string email, string password, string phone)
        {
            string hashedPassword = hashPassword(password);
            cmd = new SqlCommand("insert into Users_TBL(ShopName,OwnerName,Email,Password,Phone,Role) values('" + (shopName ?? "").Replace("'", "''") + "','" + (ownerName ?? "").Replace("'", "''") + "','" + (email ?? "").Replace("'", "''") + "','" + hashedPassword + "','" + (phone ?? "").Replace("'", "''") + "','Shop')", con);
            cmd.ExecuteNonQuery();
        }

        public DataSet selectByEmail(string email)
        {
            da = new SqlDataAdapter("select Id,ShopName,OwnerName,Email,Phone,Role from Users_TBL where Email='" + (email ?? "").Replace("'", "''") + "'", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public DataSet selectById(int id)
        {
            da = new SqlDataAdapter("select Id,ShopName,OwnerName,Email,Phone,Designation,BusinessType,GSTIN,TradeLicense,StoreAddress,City,PostalCode,IsOpenForTrade,MinExchangeAmount,AutoAcceptThreshold,Rating,Role from Users_TBL where Id='" + id + "'", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public DataSet selectPartnerShops(int excludeUserId)
        {
            da = new SqlDataAdapter("select Id, ShopName, OwnerName, isnull(nullif(ltrim(rtrim(BusinessType)),''),'Retail Partner') as BusinessType, isnull(nullif(ltrim(rtrim(City)),''),'Local Store') as City, Rating from Users_TBL where Role='Shop' and Id<>'" + excludeUserId + "' order by case when isnull(City,'')='' then 1 else 0 end, Rating desc, Id desc", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public void updateProfile(int id, string shopName, string ownerName, string phone, string designation, string businessType, string gstin, string tradeLicense, string storeAddress, string city, string postalCode)
        {
            cmd = new SqlCommand("update Users_TBL set ShopName='" + shopName + "',OwnerName='" + ownerName + "',Phone='" + phone + "',Designation='" + designation + "',BusinessType='" + businessType + "',GSTIN='" + gstin + "',TradeLicense='" + tradeLicense + "',StoreAddress='" + storeAddress + "',City='" + city + "',PostalCode='" + postalCode + "' where Id='" + id + "'", con);
            cmd.ExecuteNonQuery();
        }

        public DataSet login(string email, string password)
        {
            string hashedPassword = hashPassword(password);
            da = new SqlDataAdapter("select Id,ShopName,OwnerName,Email,Phone,Role from Users_TBL where Email='" + (email ?? "").Replace("'", "''") + "' and Password='" + hashedPassword + "'", con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public DataSet selectShopSettings(int userId)
        {
            string sql =
                "select u.Id, u.ShopName, isnull(nullif(u.City,''),'Local Area') as City, u.IsOpenForTrade, u.MinExchangeAmount, u.AutoAcceptThreshold, u.Role, " +
                "isnull(ss.LowStockThreshold, 5) as LowStockThreshold, " +
                "isnull(ss.MatchingRadiusKm, 5) as MatchingRadiusKm, " +
                "isnull(ss.TradeRadiusKm, 10) as TradeRadiusKm, " +
                "isnull(ss.AlertUrgentNeeds, 1) as AlertUrgentNeeds, " +
                "isnull(ss.AlertRequestAccepted, 1) as AlertRequestAccepted, " +
                "isnull(ss.AlertHandover, 1) as AlertHandover, " +
                "isnull(ss.NotifyEmail, 1) as NotifyEmail, " +
                "isnull(ss.NotifySms, 1) as NotifySms, " +
                "isnull(ss.NotifyWhatsapp, 1) as NotifyWhatsapp, " +
                "isnull(ss.NotifyWeeklyDigest, 0) as NotifyWeeklyDigest, " +
                "ss.UpdatedAt, " +
                "(select count(*) from Stock_TBL st where st.UserId=u.Id and st.Status='Active') as ActiveListingCount " +
                "from Users_TBL u left join ShopSettings_TBL ss on ss.UserId=u.Id " +
                "where u.Id='" + userId + "'";

            da = new SqlDataAdapter(sql, con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public void updateShopSettings(int userId, int isOpenForTrade, decimal minExchangeAmount, decimal autoAcceptThreshold, int lowStockThreshold, int matchingRadiusKm, int tradeRadiusKm, bool alertUrgent, bool alertAccepted, bool alertHandover, bool notifyEmail, bool notifySms, bool notifyWhatsapp, bool notifyDigest)
        {
            string minEx = minExchangeAmount.ToString("0.00", CultureInfo.InvariantCulture);
            string autoAcc = autoAcceptThreshold.ToString("0.00", CultureInfo.InvariantCulture);

            cmd = new SqlCommand("update Users_TBL set IsOpenForTrade='" + isOpenForTrade + "', MinExchangeAmount='" + minEx + "', AutoAcceptThreshold='" + autoAcc + "' where Id='" + userId + "'", con);
            cmd.ExecuteNonQuery();

            int aurg = alertUrgent ? 1 : 0;
            int aacc = alertAccepted ? 1 : 0;
            int ahnd = alertHandover ? 1 : 0;
            int nem = notifyEmail ? 1 : 0;
            int nsms = notifySms ? 1 : 0;
            int nwa = notifyWhatsapp ? 1 : 0;
            int ndig = notifyDigest ? 1 : 0;

            string upsertSql =
                "if exists (select 1 from ShopSettings_TBL where UserId='" + userId + "') " +
                "update ShopSettings_TBL set LowStockThreshold='" + lowStockThreshold + "', MatchingRadiusKm='" + matchingRadiusKm + "', TradeRadiusKm='" + tradeRadiusKm + "', AlertUrgentNeeds='" + aurg + "', AlertRequestAccepted='" + aacc + "', AlertHandover='" + ahnd + "', NotifyEmail='" + nem + "', NotifySms='" + nsms + "', NotifyWhatsapp='" + nwa + "', NotifyWeeklyDigest='" + ndig + "', UpdatedAt=getdate() where UserId='" + userId + "' " +
                "else " +
                "insert into ShopSettings_TBL(UserId, LowStockThreshold, MatchingRadiusKm, TradeRadiusKm, AlertUrgentNeeds, AlertRequestAccepted, AlertHandover, NotifyEmail, NotifySms, NotifyWhatsapp, NotifyWeeklyDigest, UpdatedAt) " +
                "values('" + userId + "', '" + lowStockThreshold + "', '" + matchingRadiusKm + "', '" + tradeRadiusKm + "', '" + aurg + "', '" + aacc + "', '" + ahnd + "', '" + nem + "', '" + nsms + "', '" + nwa + "', '" + ndig + "', getdate())";

            cmd = new SqlCommand(upsertSql, con);
            cmd.ExecuteNonQuery();
        }

        public bool verifyAndChangePassword(int userId, string currentPassword, string newPassword)
        {
            string currentHash = hashPassword(currentPassword);
            cmd = new SqlCommand("select count(*) from Users_TBL where Id='" + userId + "' and Password='" + currentHash + "'", con);
            int matched = Convert.ToInt32(cmd.ExecuteScalar());
            if (matched <= 0)
            {
                return false;
            }

            string newHash = hashPassword(newPassword);
            cmd = new SqlCommand("update Users_TBL set Password='" + newHash + "' where Id='" + userId + "'", con);
            cmd.ExecuteNonQuery();
            return true;
        }

        public int pauseAllActiveListings(int userId)
        {
            cmd = new SqlCommand("update Stock_TBL set Status='Paused' where UserId='" + userId + "' and Status='Active'", con);
            return cmd.ExecuteNonQuery();
        }

        public void deactivateShopAccount(int userId)
        {
            cmd = new SqlCommand("update Users_TBL set IsOpenForTrade=0, VerificationStatus='Suspended' where Id='" + userId + "'", con);
            cmd.ExecuteNonQuery();

            cmd = new SqlCommand("update Stock_TBL set Status='Paused' where UserId='" + userId + "' and Status in ('Active','Need')", con);
            cmd.ExecuteNonQuery();
        }

        public DataSet selectProfileStats(int userId)
        {
            string sql =
                "select " +
                "(select count(*) from Stock_TBL where UserId='" + userId + "') as TotalListings, " +
                "(select count(*) from Requests_TBL where SellerShopId='" + userId + "' or RequesterShopId='" + userId + "') as TotalRequests, " +
                "(select isnull(sum(OfferedAmount), 0) from Requests_TBL where (SellerShopId='" + userId + "' or RequesterShopId='" + userId + "') and Status in ('Accepted','Approved','Dispatched','Completed')) as MovedAmount, " +
                "(select count(*) from Requests_TBL where (SellerShopId='" + userId + "' or RequesterShopId='" + userId + "') and Status in ('Accepted','Approved','Dispatched','Completed')) as OkRequests, " +
                "(select count(*) from Requests_TBL where (SellerShopId='" + userId + "' or RequesterShopId='" + userId + "') and Status in ('Accepted','Approved','Dispatched','Completed','Declined','Rejected')) as DecidedRequests";

            da = new SqlDataAdapter(sql, con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }

        public DataSet selectTopbarCounts(int userId)
        {
            string sql =
                "select " +
                "(select count(*) from Requests_TBL where SellerShopId='" + userId + "' and Status='Pending') as PendingReqCount, " +
                "(select count(*) from Notifications_TBL where UserId='" + userId + "' and IsRead=0) as UnreadNotifCount";

            da = new SqlDataAdapter(sql, con);
            ds = new DataSet();
            da.Fill(ds);
            return ds;
        }
    }
}