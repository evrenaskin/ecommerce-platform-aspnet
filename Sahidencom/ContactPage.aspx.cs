using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using Sahidencom.Classes;

namespace Sahidencom
{
    public partial class ContactPage : System.Web.UI.Page
    {
        protected void Page_PreInit(object sender, EventArgs e)
        {
            if (Convert.ToBoolean(Session["IsUserAdmin"]))
            {
                this.MasterPageFile = "~/AdminLayout.Master";
            }
            else if (Convert.ToBoolean(Session["IsUserOnline"]))
            {
                this.MasterPageFile = "~/UserLayout.Master";
            }
            else
            {
                this.MasterPageFile = "~/Layout.Master";
            }
        }
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnSend_Click(object sender, EventArgs e)
        {
            SqlCommand commandAdd = new SqlCommand("Insert into Contact (ContactName, ContactMail, ContactSubject, ContactMessage) values (@pname, @pmail, @psubject, @pmsg )  ", SqlConnectionClass.connection);

            SqlConnectionClass.CheckConnection();

            commandAdd.Parameters.AddWithValue("@pname", tboxName.Text);
            commandAdd.Parameters.AddWithValue("@pmail", tboxMail.Text);
            commandAdd.Parameters.AddWithValue("@psubject", tboxSubject.Text);
            commandAdd.Parameters.AddWithValue("@pmsg", tboxMessage.Text);

            commandAdd.ExecuteNonQuery();

            lblMessage.Visible = true;
            lblMessage.Text = "We will get back to you as soon as possible.";

            tboxName.Text = "";
            tboxMail.Text = "";
            tboxSubject.Text = "";
            tboxMessage.Text = "";
        }
    }
}