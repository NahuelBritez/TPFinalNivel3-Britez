using Dominio;
using Negocio;
using System;
using System.Collections.Generic;
using System.Web.UI;

namespace Proyecto_final
{
    public partial class Default : Page
    {
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!IsPostBack)
            {
                ArticuloNegocio negocio = new ArticuloNegocio();
                try
                {
                    var lista = negocio.listar();
                    Session["listaOriginal"] = lista;

                    repRepetidor.DataSource = lista;
                    repRepetidor.DataBind();

                }
                catch (Exception ex)
                {
                    Session.Add("error", ex.ToString());
                    Response.Redirect(ResolveUrl("~/Pages/PaginaError.aspx"), false);
                }
            }
        }

        protected void btnFiltro_Click(object sender, EventArgs e)
        {
            var listaOriginal = (List<Articulo>)Session["listaOriginal"];
            var texto = txtFiltro.Text.Trim().ToUpper();
            List<Articulo> filtrada = listaOriginal;

            if (!string.IsNullOrEmpty(texto))
            {
                switch (ddlFiltro.SelectedValue)
                {
                    case "Nombre":
                        filtrada = listaOriginal.FindAll(x => x.Nombre.ToUpper().Contains(texto));
                        break;

                    case "Marca":
                        filtrada = listaOriginal.FindAll(x => x.Marca.ToString().ToUpper().Contains(texto));
                        break;

                    case "Categoria":
                        filtrada = listaOriginal.FindAll(x => x.Categoria.ToString().ToUpper().Contains(texto));
                        break;
                }
            }

            if (filtrada.Count > 0)
            {
                lblResultados.Text = "";
                repRepetidor.DataSource = filtrada;
                repRepetidor.DataBind();
            }
            else
            {
                Cargar();
                lblResultados.Text = "No se encontraron resultados";
            }
        }


        protected void btnLimpiar_Click(object sender, EventArgs e)
        {
            try
            {
                txtFiltro.Text = "";

                Cargar();
            }
            catch (Exception ex)
            {

                Session.Add("error", ex.ToString());
                Response.Redirect(ResolveUrl("~/Pages/PaginaError.aspx"), false);
            }
        }

        protected void repRepetidor_ItemCommand(object source, System.Web.UI.WebControls.RepeaterCommandEventArgs e)
        {
            string id = e.CommandArgument.ToString();

            FavoritosNegocio negocio = new FavoritosNegocio();
            try
            {

                if (e.CommandName == "verDetalle")
                {
                    Response.Redirect(ResolveUrl("~/Pages/ArticuloDetalles.aspx?id=" + id), false);

                }
                else if (e.CommandName == "favorito")
                {
                    int idUsuario = ((Usuario)Session["usuario"]).Id;
                    negocio.agregarFavorito(idUsuario, int.Parse(id));
                }

            }
            catch (Exception ex)
            {

                Session.Add("error", ex.ToString());
                Response.Redirect(ResolveUrl("~/Pages/PaginaError.aspx"), false);
            }
        }

        private void Cargar()
        {
            var listaOriginal = (List<Articulo>)Session["listaOriginal"];
            repRepetidor.DataSource = listaOriginal;
            repRepetidor.DataBind();
        }
    }
}
