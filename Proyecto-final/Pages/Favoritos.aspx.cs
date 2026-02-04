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
    public partial class Favorites : System.Web.UI.Page
    {
        public List<Articulo> ListaArticulos { get; set; }
        public bool favoritosVacio { get; set; }
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!Seguridad.sesionActiva(Session["usuario"]))
            {
                Session.Add("error", "Porfavor ingrese con un usuario para poder ver sus articulos favoritos");
                Response.Redirect(ResolveUrl("~/Pages/PaginaError.aspx"), false);
            }
            else
            {
                int idUsuario = ((Usuario)Session["usuario"]).Id;
                FavoritosNegocio negocio = new FavoritosNegocio();
                ListaArticulos = negocio.listarFavoritos(idUsuario);
                if (ListaArticulos == null || ListaArticulos.Count == 0)
                {
                    favoritosVacio = true;
                }
                else if (!IsPostBack)
                {
                    repRepetidor.DataSource = ListaArticulos;
                    repRepetidor.DataBind();
                }
            }
        }

        protected void repRepetidor_ItemCommand(object source, RepeaterCommandEventArgs e)
        {
            string id = e.CommandArgument.ToString();

            FavoritosNegocio favorito = new FavoritosNegocio();
            Usuario usuario = (Usuario)Session["usuario"];

            int idUser = usuario.Id;

            try
            {
                if (e.CommandName == "verDetalle")
                {
                    Response.Redirect(ResolveUrl("~/Pages/ArticuloDetalles.aspx?id=" + id));

                }
                else if (e.CommandName == "eliminarFavorito")
                {
                    favorito.eliminarFavorito(idUser, int.Parse(id));
                    List<Articulo> listaActualizada = favorito.listarFavoritos(idUser);

                    repRepetidor.DataSource = listaActualizada;
                    repRepetidor.DataBind();
                }
            }
            catch (Exception ex)
            {

                Session.Add("error", ex.ToString());
                Response.Redirect(ResolveUrl("~/Pages/PaginaError.aspx"), false);
            }
        }

    }
}