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
    public partial class ProductsDetails : System.Web.UI.Page
    {
        public bool articuloId {  get; set; }
        protected void Page_Load(object sender, EventArgs e)
        {
            articuloId =  Request.QueryString["id"] == null ? false : true;
            string id = Request.QueryString["id"] != null ? Request.QueryString["id"].ToString() : "";

            try
            {
                if (!(string.IsNullOrEmpty(id)))
                {

                    ArticuloNegocio negocio = new ArticuloNegocio();
                    Articulo seleccionado = (negocio.listar(id))[0];

                    lblNombre.Text = seleccionado.Nombre;
                    lblPrecio.Text = seleccionado.Precio.ToString();
                    lblMarca.Text = seleccionado.Marca.ToString();
                    lblCategoria.Text = seleccionado.Categoria.ToString();
                    lblDescripcion.Text = seleccionado.Descripcion;

                    imgArticulo.ImageUrl = seleccionado.ImagenUrl;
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