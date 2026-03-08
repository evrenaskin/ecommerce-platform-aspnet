using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using Sahidencom.Classes;
using System.Data;

namespace Sahidencom
{
    public partial class Login : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            
        }

        protected void btnLogin_Click(object sender, EventArgs e)
        {
            if (Convert.ToBoolean(Session["IsUserAdmin"]) || Convert.ToBoolean(Session["IsUserOnline"]))
            {
                Response.Redirect("Logout.aspx");
                return;
            }

            try
            {
                string shaPass = Sha256Converter.ComputeSha256Hash(tboxPassword.Text);

                DataTable dt = DatabaseHelper.GetUserByCredentials(tboxMail.Text, shaPass);

                if (dt.Rows.Count > 0)
                {
                    DataRow user = dt.Rows[0];

                    if (Convert.ToInt32(user["UserRole"]) == 1)
                    {
                        Session["IsUserAdmin"] = true;
                        Session["UserMail"] = user["UserMail"].ToString();
                        Response.Redirect("AdminMainPage.aspx");
                    }
                    else
                    {
                        Session["IsUserOnline"] = true;
                        Session["UserMail"] = user["UserMail"].ToString();
                        Session["FirstName"] = user["FirstName"].ToString();
                        Session["UserID"] = user["UserID"].ToString();
                        Response.Redirect("UserMainPage.aspx");
                    }
                }
                else
                {
                    Response.Write("Incorrect email or password");
                }
            }
            catch (Exception ex)
            {
                Response.Write("An error occurred: " + ex.Message);
            }
        }


    }
}