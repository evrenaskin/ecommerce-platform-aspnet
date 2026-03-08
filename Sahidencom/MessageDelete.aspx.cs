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
    public partial class MessageDelete : System.Web.UI.Page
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
            if (Convert.ToBoolean(Session["IsUserAdmin"]))
                {
                int selectedID = Convert.ToInt32(Request.QueryString["id"]);

                SqlCommand commandDelete = new SqlCommand("Delete from Contact where ContactID = @pid", SqlConnectionClass.connection);

                SqlConnectionClass.CheckConnection();

                commandDelete.Parameters.AddWithValue("@pid", selectedID);

                commandDelete.ExecuteNonQuery();

                Response.Redirect("Messages.aspx");
            }
            else
            {
                Response.Redirect("Login.aspx");
            }

        }
    }
}