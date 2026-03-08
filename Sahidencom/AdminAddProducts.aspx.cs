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
    public partial class AdminAddProducts : System.Web.UI.Page
    {
        protected void Page_PreInit(object sender, EventArgs e)
        {
            if (Convert.ToBoolean(Session["IsUserAdmin"]))
            {
                this.MasterPageFile = "~/AdminLayout.Master";
            }
        }
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Convert.ToBoolean(Session["IsUserAdmin"]))
            {
                SqlDataReader dr = DatabaseHelper.GetProducts(false);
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