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
    public partial class Messages : System.Web.UI.Page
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
                SqlCommand commandList = new SqlCommand("Select * from Contact", SqlConnectionClass.connection);

                SqlConnectionClass.CheckConnection();

                SqlDataReader dr = commandList.ExecuteReader();

                DataList1.DataSource = dr;

                DataList1.DataBind();

                dr.Close();
            }
            else
            {
                Response.Redirect("Login.aspx");
            }

        }


    }
}