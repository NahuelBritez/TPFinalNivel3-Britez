using Dominio;
using Negocio;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Proyecto_final.Pages
{
    public partial class Registro : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {

        }

        protected void btnRegistro_Click(object sender, EventArgs e)
        {
            try
            {
                Page.Validate();
                if (!Page.IsValid)
                    return;

                Usuario user = new Usuario();
                UsuarioNegocio usuarioNegocio = new UsuarioNegocio();
                user.Email = txtEmail.Text;
                user.Pass = txtPass.Text;
                user.Id = usuarioNegocio.insertarNuevo(user);
                Session.Add("usuario", user);

                Response.Redirect(ResolveUrl("~/Default.aspx"), false);
            }
            catch (Exception ex)
            {

                Session.Add("error", ex.ToString());
                Response.Redirect(ResolveUrl("~/Pages/PaginaError.aspx"), false);
            }
        }
    }
}