using Sahidencom.Classes;
using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Sahidencom
{
    public partial class DeleteProducts : System.Web.UI.Page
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
                int SelectedID = Convert.ToInt32(Request.QueryString["productid"]);

                SqlCommand commandDelete = new SqlCommand("Delete from Products where ProductID = @pid", SqlConnectionClass.connection);

                SqlConnectionClass.CheckConnection();

                commandDelete.Parameters.AddWithValue("@pid", SelectedID);

                commandDelete.ExecuteNonQuery();

                Response.Redirect("AdminAddProducts.aspx");
            }
            else
            {
                Response.Redirect("Login.aspx");
            }
        }
    }
}