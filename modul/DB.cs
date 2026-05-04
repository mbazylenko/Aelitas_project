using System;
using System.Collections.Generic;
using System.Data;
using System.Data.Common;
using System.Linq;
using System.Text;
using System.Threading.Tasks;
using MySql.Data.MySqlClient;

namespace modul
{
    internal class DB
    {
        private static DB instance;
        private readonly string connectionString = "server = cfif31.ru; port=3306; username=ISPr25-21_ZhabolbaevaAK; password=ISPr25-21_ZhabolbaevaAK; database=ISPr25-21_ZhabolbaevaAK_ekz_modul;";
        private MySqlConnection connection;

        private DB()
        {
            connection = new MySqlConnection(connectionString);
            connection.Open();
        }
        public static DB GetInstance()
        {
            if (instance == null)
                instance = new DB();
            return instance;
        }

        public void OpenConnection()
        {
            if (connection.State == ConnectionState.Closed)
                connection.Open();

        }
        public void CloseConnection()
        {
            if (connection.State == ConnectionState.Open)
                connection.Close();

        }

        public MySqlConnection GetConnection() => connection;



    }
}
    
