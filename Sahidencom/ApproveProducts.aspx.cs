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
    public partial class ApproveProducts : System.Web.UI.Page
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

                SqlCommand commandApprove = new SqlCommand("Update Products set ProductConfirmation = @pconf where ProductID = @pid", SqlConnectionClass.connection);

                SqlConnectionClass.CheckConnection();

                commandApprove.Parameters.AddWithValue("@pconf", true);
                commandApprove.Parameters.AddWithValue("@pid", SelectedID);

                commandApprove.ExecuteNonQuery();

                Response.Redirect("AdminAddProducts.aspx");
            }
            else
            {
                Response.Redirect("Login.aspx");
            }


        }
    }
}