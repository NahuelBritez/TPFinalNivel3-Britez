using Dominio;
using Negocio;
using System;
using System.Collections.Generic;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Proyecto_final
{
    public partial class Profile : System.Web.UI.Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            try
            {
                if (!IsPostBack && Seguridad.sesionActiva(Session["usuario"]))
                {
                    Usuario user = (Usuario)Session["usuario"];
                    txtNombre.Text = user.Nombre;
                    txtApellido.Text = user.Apellido;
                    if (!string.IsNullOrEmpty(user.UrlImagen))
                        imgAvatarPreview.ImageUrl = "~/Images/" + user.UrlImagen;
                }
            }
            catch (Exception ex)
            {

                Session.Add("error", ex.ToString());
                Response.Redirect(ResolveUrl("~/Pages/PaginaError.aspx"), false);
            }
        }

        protected void txtUrlImagen_TextChanged(object sender, EventArgs e)
        {

        }


        protected void btnGuardar_Click(object sender, EventArgs e)
        {
            try
            {

                UsuarioNegocio negocio = new UsuarioNegocio();
                Usuario user = (Usuario)Session["usuario"];
                if (txtUrlImagen.PostedFile.FileName != "")
                {
                    string ruta = Server.MapPath("../Images/");
                    txtUrlImagen.PostedFile.SaveAs(ruta + "perfil-" + user.Id + ".jpg");
                    user.UrlImagen = "perfil-" + user.Id + ".jpg";
                }

                user.Nombre = txtNombre.Text;
                user.Apellido = txtApellido.Text;


                negocio.actualizar(user);


                Image img = (Image)Master.FindControl("imgAvatar");
                img.ImageUrl = "~/Images/" + user.UrlImagen;
            }

            catch (Exception ex)
            {
                Session.Add("error", ex.ToString());
            }
        }
    }
}