<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="ArticuloDetalles.aspx.cs" Inherits="Proyecto_final.ProductsDetails" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .details-wrap{
            background:#fff;
            border:1px solid rgba(13,110,253,.12);
            border-radius:18px;
            box-shadow:0 10px 24px rgba(0,0,0,.06);
            padding:22px;
        }

        .img-frame{
            background:#f6f9ff;
            border:1px solid rgba(13,110,253,.12);
            border-radius:18px;
            padding:14px;
            min-height:320px;
            display:flex;
            align-items:center;
            justify-content:center;
        }

        .img-frame img{
            max-height:420px;
            width:100%;
            object-fit:contain;
            border-radius:14px;
            display:block;
        }

        .meta-pill{
            display:inline-flex;
            align-items:center;
            gap:.5rem;
            padding:.35rem .65rem;
            border-radius:999px;
            background:rgba(11,94,215,.08);
            border:1px solid rgba(11,94,215,.12);
            color:#0b5ed7;
            font-weight:700;
            font-size:.9rem;
        }

        .price{
            font-weight:800;
            color:#0b5ed7;
            letter-spacing:-.3px;
        }

        .desc{
            color:#6c757d;
            line-height:1.65;
        }

        .soft-hr{
            height:1px;
            background:rgba(0,0,0,.06);
            border:0;
            margin:18px 0;
        }

        .btn{
            border-radius:12px;
            font-weight:700;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <%if (articuloId != false)
        { %>

    <div class="container my-4">
        <div class="details-wrap">
            <div class="row g-4 align-items-start">

                 <%--Imagen--%>
                <div class="col-12 col-lg-5">
                    <div class="img-frame">
                        <asp:Image ID="imgArticulo" runat="server" CssClass="img-fluid" />
                    </div>
                </div>

                <%--Información--%>
                <div class="col-12 col-lg-7">

                    <h1 class="fw-bold text-dark mb-2" style="letter-spacing:-.4px;">
                        <asp:Label ID="lblNombre" runat="server" />
                    </h1>

                    <div class="d-flex flex-wrap align-items-center gap-2 mb-3">
                        <div class="price fs-2">
                            $<asp:Label ID="lblPrecio" runat="server" />
                        </div>

                        <span class="meta-pill">
                            Marca: <asp:Label ID="lblMarca" runat="server" CssClass="text-dark fw-semibold" />
                        </span>

                        <span class="meta-pill">
                            Categoría: <asp:Label ID="lblCategoria" runat="server" CssClass="text-dark fw-semibold" />
                        </span>
                    </div>

                    <hr class="soft-hr" />

                    <p class="desc fs-5 mb-0">
                        <asp:Label ID="lblDescripcion" runat="server" />
                    </p>

                    <%-- Botón volver--%>
                    <div class="d-flex justify-content-end mt-4">
                        <a href="<%= ResolveUrl("~/Default.aspx") %>" class="btn btn-primary  px-4 py-2 shadow-sm">
                            Volver
                        </a>
                    </div>

                </div>
            </div>
        </div>
    </div>

    <% }
        else
        { %>
    <%--Producto no seleccionado--%>
    <div class="container my-4">
        <div class="details-wrap text-center">
            <h2 class="fw-bold text-primary mb-2">No ha seleccionado ningún artículo</h2>
            <p class="text-muted mb-3">Volvé al catálogo para elegir un producto.</p>
            <a href="<%= ResolveUrl("~/Default.aspx") %>" class="btn btn-primary px-4 shadow-sm">Volver</a>
        </div>
    </div>

    <% } %>
</asp:Content>
