<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Default.aspx.cs" Inherits="Proyecto_final.Default" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <asp:ScriptManager ID="ScriptManager1" runat="server" />

    <asp:UpdatePanel ID="upCatalogo" runat="server" UpdateMode="Conditional">
        <ContentTemplate>

            <%--Filtro cards--%>
            <div class="container-fluid mt-4">
                <div class="row">

                    <div class="col-lg-3 mb-4">
                        <div class="card shadow-sm border-0 rounded-4 position-sticky" style="top: 90px;">
                            <div class="card-body">

                                <h5 class="fw-semibold text-primary mb-3">Filtrar productos</h5>

                                <div class="mb-3">
                                    <label class="form-label fw-semibold">Buscar</label>
                                    <asp:TextBox
                                        runat="server"
                                        ID="txtFiltro"
                                        CssClass="form-control rounded-3 shadow-sm"
                                        placeholder="Escribí para buscar..." />
                                    <asp:Label Text="" runat="server" ID="lblResultados"/>
                                </div>

                                <div class="mb-3">
                                    <label class="form-label fw-semibold">Filtrar por</label>
                                    <asp:DropDownList
                                        ID="ddlFiltro"
                                        runat="server"
                                        AutoPostBack="false"
                                        CssClass="form-select rounded-3 shadow-sm">
                                        <asp:ListItem Text="Nombre" />
                                        <asp:ListItem Text="Marca" />
                                        <asp:ListItem Text="Categoria" />
                                    </asp:DropDownList>
                                </div>

                                <%-- Botón aplicar y limpiar filtro --%>
                                <div class="d-flex gap-2">
                                    <asp:Button
                                        Text="Aplicar"
                                        ID="btnFiltro"
                                        runat="server"
                                        CssClass="btn btn-primary flex-fill fw-semibold rounded-3"
                                        OnClick="btnFiltro_Click" />

                                    <asp:Button
                                        Text="Limpiar"
                                        ID="btnLimpiar"
                                        runat="server"
                                        CssClass="btn btn-outline-primary flex-fill fw-semibold rounded-3"
                                        OnClick="btnLimpiar_Click" />
                                </div>

                            </div>
                        </div>
                    </div>

                    <%-- Cards --%>
                    <div class="col-lg-9">

                        <h2 class="fw-bold text-primary mb-4">Mi tienda</h2>

                        <div class="row row-cols-1 row-cols-md-2 row-cols-xl-3 g-4">

                            <asp:Repeater runat="server" ID="repRepetidor" OnItemCommand="repRepetidor_ItemCommand">
                                <ItemTemplate>
                                    <div class="col">
                                        <div class="card h-100 border-0 shadow-sm rounded-4 product-card">

                                            <img src="<%#Eval("ImagenUrl")%>"
                                                class="card-img-top rounded-top-4"
                                                style="height: 200px; object-fit: cover;"
                                                alt="Imagen del artículo" />

                                            <div class="card-body d-flex flex-column">

                                                <h5 class="card-title fw-semibold text-dark">
                                                    <%#Eval("Nombre")%>
                                                </h5>

                                                <div class="fw-semibold text-dark" style="font-size: 15px;">
                                                    Marca: <%#Eval("Marca")%>
                                                </div>
                                                <div class="fw-semibold text-dark" style="font-size: 15px;">
                                                    Categoria: <%#Eval("Categoria")%>
                                                </div>

                                                <p class="card-text text-muted small mb-3">
                                                    <%#Eval("Descripcion")%>
                                                </p>

                                                <span class="fw-bold text-primary fs-5">
                                                    <%# String.Format("{0:C}", Eval("Precio")) %>
                                                </span>

                                                <div class="mt-auto d-flex justify-content-between align-items-center">

                                                    <%--Botón ver detalles--%>
                                                    <asp:Button Text="Detalle"
                                                        runat="server"
                                                        CssClass="btn btn-primary"
                                                        CommandArgument='<%# Eval("Id") %>'
                                                        CommandName="verDetalle" />


                                                    <%--Botón agregar a favoritos--%>
                                                    <%if (Negocio.Seguridad.sesionActiva(Session["usuario"]))
                                                        { %>
                                                            <asp:Button Text="★"
                                                                ID="btnFavorito"
                                                                runat="server"
                                                                CssClass="btn btn-warning rounded-circle p-0"
                                                                Style="width: 38px; height: 38px;"
                                                                CommandArgument='<%# Eval("Id") %>'
                                                                CommandName="favorito" />
                                                       <% } %>
                                                </div>
                                            </div>
                                        </div>
                                    </div>
                                </ItemTemplate>
                            </asp:Repeater>

                        </div>
                    </div>

                </div>
            </div>

        </ContentTemplate>
    </asp:UpdatePanel>

</asp:Content>
