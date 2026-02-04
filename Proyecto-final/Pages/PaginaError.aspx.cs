using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Proyecto_final.Pages
{
    public partial class PaginaError : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (Session["error"].ToString() == "" )
            {
                lblError.Text = "Accediste de manera directa.";
            }
            else
            {
                lblError.Text = Session["error"].ToString();
            }
        }
    }
}