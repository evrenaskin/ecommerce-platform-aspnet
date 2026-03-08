using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Sahidencom
{
    public partial class UserLayout : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["FirstName"] != null) // Kullanıcı adı session'da varsa
            {
                lblUserName.Text = Session["FirstName"].ToString().ToUpper(); // Kullanıcı adını label'a yazdırıyoruz
            }
        }
    }
    
}