using Proyecto_final.Pages;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;
using Negocio;
using Dominio;

namespace Proyecto_final
{
    public partial class Site : System.Web.UI.MasterPage
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            imgAvatar.ImageUrl = "https://simg.nicepng.com/png/small/202-2022264_usuario-annimo-usuario-annimo-user-icon-png-transparent.png";
            if (Seguridad.sesionActiva(Session["usuario"]))
            {
                var user = (Usuario)Session["usuario"];
                lblUsuario.Text = user.Email;
                if (!string.IsNullOrEmpty(user.UrlImagen))
                {
                    imgAvatar.ImageUrl = "~/Images/" + user.UrlImagen;
                }
            }
            else
            {
                lblUsuario.Text = "";
            }


            bool paginaPublica = (Page is Login) || (Page is Registro) || (Page is Default) || (Page is PaginaError) || (Page is ProductsDetails);

            if (!paginaPublica && !Seguridad.sesionActiva(Session["usuario"]))
                Response.Redirect(ResolveUrl("~/Pages/Login.aspx"), false);
        }

        protected void btnSalir_Click(object sender, EventArgs e)
        {
            Session.Clear();
            Response.Redirect(ResolveUrl("~/Pages/Login.aspx"), false);
        }
    }
}