<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Favoritos.aspx.cs" Inherits="Proyecto_final.Favorites" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .fav-header {
            display: flex;
            align-items: center;
            justify-content: space-between;
            gap: 12px;
            margin-bottom: 18px;
        }

        .fav-title {
            margin: 0;
            font-weight: 800;
            color: #0b5ed7;
        }

        .fav-subtitle {
            margin: 0;
            color: #6c757d;
        }

        .fav-card {
            border: 1px solid rgba(13,110,253,.12);
            border-radius: 18px;
            overflow: hidden;
            background: #fff;
            box-shadow: 0 10px 24px rgba(0,0,0,.06);
            transition: transform .18s ease, box-shadow .18s ease;
        }

        .fav-img-wrap {
            background: #f6f9ff;
            height: 190px;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 12px;
        }

        .fav-img {
            width: 100%;
            height: 100%;
            object-fit: cover;
            display: block;
        }

        .fav-desc {
            color: #6c757d;
            margin-bottom: 0;
            display: -webkit-box;
            -webkit-line-clamp: 2;
            -webkit-box-orient: vertical;
            overflow: hidden;
            min-height: 42px;
        }

        .fav-empty {
            background: #fff;
            border: 1px dashed rgba(13,110,253,.35);
            border-radius: 18px;
            padding: 28px;
        }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <%-- Header --%>
    <div class="fav-header">
        <div>
            <h2 class="fav-title">Mis Favoritos</h2>
            <p class="fav-subtitle">Tus productos guardados en una lista rápida.</p>
        </div>

        <a href="<%= ResolveUrl("~/Default.aspx") %>" class="btn btn-outline-primary fw-semibold rounded-3">← Volver al Home
        </a>
    </div>

    <%if (favoritosVacio == true)
        { %>
    <div class="fav-empty text-center">
        <h5 class="fw-bold text-primary mb-2">Todavía no tenés favoritos</h5>
        <p class="text-muted mb-3">Explorá el catálogo y marcá productos con la estrella.</p>
        <a href="<%= ResolveUrl("~/Default.aspx") %>" class="btn btn-primary fw-semibold rounded-3 shadow-sm">Ir al catálogo
        </a>
    </div>
    <%}
        else
        { %>
    <%-- Cards --%>
    <div class="row row-cols-1 row-cols-md-2 row-cols-xl-3 g-4">
        <asp:Repeater ID="repRepetidor" runat="server" OnItemCommand="repRepetidor_ItemCommand">
            <ItemTemplate>

                <div class="col">
                    <div class="fav-card h-100">

                        <div class="fav-img-wrap">
                            <img src="<%#Eval("ImagenUrl")%>"
                                class="fav-img"
                                alt="Imagen del artículo" />
                        </div>

                        <div class="p-3 d-flex flex-column">
                            <h5 class="fw-bold text-dark mb-1"><%# Eval("Nombre") %></h5>
                            <p class="fav-desc"><%# Eval("Descripcion") %></p>

                            <div class="mt-auto d-flex gap-2">
                                <asp:Button Text="Detalle"
                                    runat="server"
                                    CssClass="btn btn-primary w-100"
                                    CommandArgument='<%# Eval("Id") %>'
                                    CommandName="verDetalle" />

                                <asp:Button Text="Eliminar"
                                    runat="server"
                                    CssClass="btn btn-outline-danger w-100"
                                    CommandArgument='<%# Eval("Id") %>'
                                    CommandName="eliminarFavorito" />
                            </div>
                        </div>

                    </div>
                </div>

            </ItemTemplate>
        </asp:Repeater>
    </div>
    <%}%>
</asp:Content>
