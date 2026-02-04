using Dominio;
using Negocio;
using System;
using System.Collections.Generic;
using System.Data.SqlClient;
using System.Linq;
using System.Web;
using System.Web.UI;
using System.Web.UI.WebControls;

namespace Proyecto_final.Pages
{
    public partial class FormularioArticulo : System.Web.UI.Page
    {
        public bool confirmaEliminacion { get; set; }
        protected void Page_Load(object sender, EventArgs e)
        {
            if (!Seguridad.esAdmin(Session["usuario"]))
            {
                Session.Add("error", "Se requiere permisos de admin para acceder a esta pantalla");
                Response.Redirect(ResolveUrl("~/Pages/PaginaError.aspx"), false);
            }


            try
            {
                if (!IsPostBack)
                {
                    CategoriaNegocio negocioCat = new CategoriaNegocio();
                    List<Categoria> listaCategorias = negocioCat.listar();

                    MarcaNegocio negocioMarca = new MarcaNegocio();
                    List<Marca> listaMarcas = negocioMarca.listar();

                    ddlCategoria.DataSource = listaCategorias;
                    ddlCategoria.DataValueField = "Id";
                    ddlCategoria.DataTextField = "Descripcion";
                    ddlCategoria.DataBind();

                    ddlMarca.DataSource = listaMarcas;
                    ddlMarca.DataValueField = "Id";
                    ddlMarca.DataTextField = "Descripcion";
                    ddlMarca.DataBind();
                }


                //Modo modificacion
                string id = Request.QueryString["id"] != null ? Request.QueryString["id"].ToString() : "";

                if (!(string.IsNullOrEmpty(id)) && !IsPostBack)
                {
                    btnAceptar.Text = "Modificar";
                    ArticuloNegocio negocio = new ArticuloNegocio();
                    Articulo seleccionado = (negocio.listar(id))[0];

                    Session.Add("articuloSeleccionado", seleccionado);

                    txtCodigo.Text = seleccionado.Codigo;
                    txtNombre.Text = seleccionado.Nombre;
                    txtPrecio.Text = seleccionado.Precio.ToString();
                    txtImagenUrl.Text = seleccionado.ImagenUrl;
                    txtDescripcion.Text = seleccionado.Descripcion;

                    ddlCategoria.SelectedValue = seleccionado.Categoria.Id.ToString();
                    ddlMarca.SelectedValue = seleccionado.Marca.Id.ToString();
                    txtImagenUrl_TextChanged(sender, e);
                }

            }
            catch ( Exception ex)
            {

                Session.Add("error", ex.ToString());
                Response.Redirect(ResolveUrl("~/Pages/PaginaError.aspx"), false);
            }
        }

        protected void btnAceptar_Click(object sender, EventArgs e)
        {
            Page.Validate();
            if (!Page.IsValid) return;

            try
            {
                Articulo nuevo = new Articulo();
                ArticuloNegocio negocio = new ArticuloNegocio();

                nuevo.Codigo = txtCodigo.Text;
                nuevo.Nombre = txtNombre.Text;
                nuevo.Descripcion = txtDescripcion.Text;
                nuevo.Precio = Decimal.Parse(txtPrecio.Text);
                nuevo.ImagenUrl = txtImagenUrl.Text;

                nuevo.Marca = new Marca();
                nuevo.Marca.Id = int.Parse(ddlMarca.SelectedValue);
                nuevo.Categoria = new Categoria();
                nuevo.Categoria.Id = int.Parse(ddlCategoria.SelectedValue);


                if (Request.QueryString["id"] != null)
                {
                    nuevo.Id = int.Parse(Request.QueryString["id"]);
                    negocio.modificar(nuevo);
                }
                else
                {
                    negocio.agregar(nuevo);
                }
                Response.Redirect(ResolveUrl("~/Pages/Articulos.aspx"), false);
            }
            catch (Exception ex)
            {
                Session.Add("error", ex.ToString());
                Response.Redirect(ResolveUrl("~/Pages/PaginaError.aspx"), false);
            }
            
        }

        protected void txtImagenUrl_TextChanged(object sender, EventArgs e)
        {
                imgArticulo.ImageUrl = txtImagenUrl.Text;
        }

        protected void btnEliminarConfirmado_Click(object sender, EventArgs e)
        {
            try
            {
                if (chkConfirmarEliminacion.Checked)
                {
                    ArticuloNegocio negocio = new ArticuloNegocio();
                    negocio.eliminar(int.Parse(Request.QueryString["id"]));
                    Response.Redirect(ResolveUrl("~/Pages/Articulos.aspx"), false);
                }
            }
            catch (Exception ex)
            {
                Session.Add("error", ex.ToString());
                Response.Redirect(ResolveUrl("~/Pages/PaginaError.aspx"), false);
            }
        }

        protected void btnEliminar_Click(object sender, EventArgs e)
        {
            confirmaEliminacion = true;
        }

    }
}