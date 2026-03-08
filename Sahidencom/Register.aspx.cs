using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using Sahidencom.Classes;
using System.ComponentModel.Design;

namespace Sahidencom
{
    public partial class Register : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnRegister_Click(object sender, EventArgs e)
        {
            if ((Convert.ToBoolean(Session["IsUserAdmin"])) || (Convert.ToBoolean(Session["IsUserOnline"])))
            {
                Response.Redirect("Logout.aspx");
            }
            else
            {
                SqlCommand commandRegister = new SqlCommand("Insert into Users (FirstName, LastName, UserMail, UserPassword, UserPhoneNumber) values (@pname, @plastname, @pmail, @ppswd, @pphone)", SqlConnectionClass.connection);

                SqlConnectionClass.CheckConnection();

                string newPass = Sha256Converter.ComputeSha256Hash(tboxPassword.Text);

                commandRegister.Parameters.AddWithValue("@pname", tboxFirstName.Text);
                commandRegister.Parameters.AddWithValue("@plastname", tboxLastName.Text);
                commandRegister.Parameters.AddWithValue("@pmail", tboxMail.Text);
                commandRegister.Parameters.AddWithValue("@ppswd", newPass);
                commandRegister.Parameters.AddWithValue("@pphone", tboxPhone.Text);

                commandRegister.ExecuteNonQuery();

                lblMessage.Visible = true;
                lblMessage.Text = "Registration successful. You can log in.";

                tboxFirstName.Text = "";
                tboxLastName.Text = "";
                tboxMail.Text = "";
                tboxPassword.Text = "";
                tboxPhone.Text = "";

            }

        }
    }
}