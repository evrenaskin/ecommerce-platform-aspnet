using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using System.Data.SqlClient;
using Sahidencom.Classes;
using System.Data;
using System.IO;

namespace Sahidencom
{
    public partial class AddProducts : System.Web.UI.Page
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

        protected void Button1_Click(object sender, EventArgs e)
        {
            if (FileUpload1.HasFile)
            {
                try
                {
                    string fileName = Path.GetFileName(FileUpload1.FileName);
                    string uploadPath = Server.MapPath("~/UrunFoto/");

                    FileUpload1.SaveAs(uploadPath + fileName);

                    LabelMessage.ForeColor = System.Drawing.Color.Green;
                    LabelMessage.Text = "File uploaded successfully.";


                    UploadedImage.ImageUrl = "UrunFoto/" + fileName;
                    UploadedImage.Visible = true;
                }
                catch (Exception ex)
                {
                    LabelMessage.Text = "An error occurred during upload: " + ex.Message;
                }
            }
            else
            {
                LabelMessage.Text = "Please select a file.";
            }
        }


        protected void Page_Load(object sender, EventArgs e)
        {


            if (Convert.ToBoolean(Session["IsUserOnline"]))
            {
                if (Page.IsPostBack == false)
                {
                    try
                    {
                        DataTable dtCategories = DatabaseHelper.GetCategories();

                        combobox.DataTextField = "CategoryName";
                        combobox.DataValueField = "CategoryID";
                        combobox.DataSource = dtCategories;
                        combobox.DataBind();
                    }
                    catch (Exception ex)
                    {
                        lblMessage.Visible = true;
                        lblMessage.Text = "An error occurred while loading data: " + ex.Message;
                    }
                }
            }
            else
            {
                Response.Redirect("Login.aspx");
            }





        }

        protected void btnSend_Click(object sender, EventArgs e)
        {
            try
            {
                int userId = Convert.ToInt32(Session["UserID"]);
                int categoryId = Convert.ToInt32(combobox.SelectedValue);
                string title = tboxTitle.Text;
                string photo = UploadedImage.ImageUrl;
                string description = tboxDescription.Text;
                decimal price = Convert.ToDecimal(tboxPrice.Text);

                DatabaseHelper.AddProduct(userId, categoryId, title, photo, description, price);

                lblMessage.Visible = true;
                lblMessage.Text = "Your ad has been submitted and will be published after approval.";

                tboxTitle.Text = "";
                UploadedImage.Visible = false;
                tboxDescription.Text = "";
                tboxPrice.Text = "";
            }
            catch (Exception ex)
            {
                lblMessage.Visible = true;
                lblMessage.Text = "Error: " + ex.Message;
            }
        }
    }
}