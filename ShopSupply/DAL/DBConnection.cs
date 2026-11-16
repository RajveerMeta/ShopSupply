using System;
using System.Configuration;
using System.Data.SqlClient;

namespace ShopSupply.DAL
{
    /// <summary>
    /// Centralized database connection provider for ShopSupply using ADO.NET.
    /// Manages retrieval of connection strings from Web.config and supplies configured SqlConnection objects.
    /// </summary>
    public static class DBConnection
    {
        private const string ConnectionStringName = "db";

        /// <summary>
        /// Retrieves the connection string from Web.config.
        /// Throws ConfigurationErrorsException if missing or empty.
        /// </summary>
        public static string ConnectionString
        {
            get
            {
                ConnectionStringSettings settings = ConfigurationManager.ConnectionStrings[ConnectionStringName];
                if (settings == null || string.IsNullOrWhiteSpace(settings.ConnectionString))
                {
                    throw new ConfigurationErrorsException(
                        $"Connection string '{ConnectionStringName}' not found in Web.config. " +
                        "Please ensure <connectionStrings> contains an entry with name=\"db\".");
                }
                return settings.ConnectionString;
            }
        }

        /// <summary>
        /// Creates and returns a new SqlConnection configured with the application connection string.
        /// The connection is returned unopened so callers can manage its lifecycle inside a 'using' block.
        /// </summary>
        /// <returns>A new, unopened SqlConnection instance.</returns>
        public static SqlConnection GetConnection()
        {
            return new SqlConnection(ConnectionString);
        }

        /// <summary>
        /// Creates, opens, and returns a new SqlConnection.
        /// Caller is responsible for disposing the connection inside a 'using' block.
        /// </summary>
        /// <returns>An opened SqlConnection instance.</returns>
        public static SqlConnection GetOpenConnection()
        {
            SqlConnection connection = new SqlConnection(ConnectionString);
            connection.Open();
            return connection;
        }
    }
}
