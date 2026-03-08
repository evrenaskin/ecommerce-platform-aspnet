using System;
using System.Collections.Generic;
using System.Data;
using System.Data.SqlClient;
using System.Linq;
using System.Web;

namespace Sahidencom.Classes
{
    public class DatabaseHelper
    {
        public static void AddProduct(int userId, int categoryId, string title, string photo, string description, decimal price)
        {
            try
            {
                SqlConnectionClass.CheckConnection();

                string query = "INSERT INTO Products (UserID, CategoryID, ProductTitle, ProductPhoto, ProductDescription, ProductPrice) " +
                               "VALUES (@puser, @pcategory, @ptitle, @pphoto, @pdescription, @pprice)";

                using (SqlCommand command = new SqlCommand(query, SqlConnectionClass.connection))
                {
                    command.Parameters.AddWithValue("@puser", userId);
                    command.Parameters.AddWithValue("@pcategory", categoryId);
                    command.Parameters.AddWithValue("@ptitle", title);
                    command.Parameters.AddWithValue("@pphoto", photo);
                    command.Parameters.AddWithValue("@pdescription", description);
                    command.Parameters.AddWithValue("@pprice", price);

                    command.ExecuteNonQuery();
                }
            }
            catch (Exception ex)
            {
                throw new Exception("An error occurred while adding the product to the database: " + ex.Message);
            }
        }

        public static DataTable GetCategories()
        {
            DataTable dtCategories = new DataTable();

            try
            {
                SqlConnectionClass.CheckConnection();

                string query = "SELECT * FROM Categories";
                using (SqlCommand command = new SqlCommand(query, SqlConnectionClass.connection))
                {
                    SqlDataAdapter da = new SqlDataAdapter(command);
                    da.Fill(dtCategories);
                }
            }
            catch (Exception ex)
            {
                throw new Exception("An error occurred while fetching category data: " + ex.Message);
            }

            return dtCategories;
        }

        public static SqlDataReader GetProducts(bool productConfirmation)
        {
            SqlDataReader dr = null;

            try
            {
                SqlConnectionClass.CheckConnection();

                string query = "SELECT * FROM Products p " +
                               "JOIN Categories c ON c.CategoryID = p.CategoryID " +
                               "JOIN Users u ON u.UserID = p.UserID " +
                               "WHERE ProductConfirmation = @pcon";

                SqlCommand commandList = new SqlCommand(query, SqlConnectionClass.connection);
                commandList.Parameters.AddWithValue("@pcon", productConfirmation);

                dr = commandList.ExecuteReader();
            }
            catch (Exception ex)
            {
                throw new Exception("An error occurred while fetching product data: " + ex.Message);
            }

            return dr;
        }

        public static DataTable GetUserByCredentials(string email, string hashedPassword)
        {
            DataTable dt = new DataTable();

            try
            {
                SqlConnectionClass.CheckConnection();

                string query = "SELECT * FROM Users WHERE UserMail = @pmail AND UserPassword = @ppswd";
                using (SqlCommand command = new SqlCommand(query, SqlConnectionClass.connection))
                {
                    command.Parameters.AddWithValue("@pmail", email);
                    command.Parameters.AddWithValue("@ppswd", hashedPassword);

                    SqlDataAdapter da = new SqlDataAdapter(command);
                    da.Fill(dt);
                }
            }
            catch (Exception ex)
            {
                throw new Exception("An error occurred during login: " + ex.Message);
            }

            return dt;
        }
    }
}