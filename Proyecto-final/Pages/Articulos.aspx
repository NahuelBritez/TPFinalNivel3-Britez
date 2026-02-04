<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Articulos.aspx.cs" Inherits="Proyecto_final.Products" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <div class="card shadow-sm border-0 rounded-4">
        <div class="card-body">

            <h5 class="card-title mb-3 fw-semibold text-primary">Listado de Artículos</h5>

            <%--Filtro rapido--%>
            <div class="row g-2 align-items-end">
                <div class="col">
                    <asp:TextBox runat="server" ID="txtFiltro" CssClass="form-control" AutoPostBack="true" OnTextChanged="txtFiltro_TextChanged" />
                </div>
                <div class="col-auto">
                    <asp:Button Text="Limpiar filtro" ID="btnLimpiar" runat="server" OnClick="btnLimpiar_Click" CssClass="btn btn-primary" />
                </div>
            </div>
            <%-- Filtro avanzado --%>
            <div class="col-6" style="display: flex; flex-direction: column; justify-content: flex-end">
                <div class="mb-3">
                    <asp:CheckBox Text="Filtro Avanzado" ID="chkAvanzado" AutoPostBack="true" OnCheckedChanged="chkAvanzado_CheckedChanged" runat="server" />
                </div>
            </div>
            <%if (chkAvanzado.Checked)
                { %>
            <div class="row">
                <div class="col-3">

                    <%-- Campo para filtrar --%>
                    <div class="mb-3">
                        <asp:Label Text="Campo" runat="server" />
                        <asp:DropDownList ID="ddlCampo" AutoPostBack="true" CssClass="form-control" OnSelectedIndexChanged="ddlCampo_SelectedIndexChanged" runat="server">
                            <asp:ListItem Text="Precio" />
                            <asp:ListItem Text="Nombre" />
                            <asp:ListItem Text="Descripcion" />
                            <asp:ListItem Text="Codigo" />
                            <asp:ListItem Text="Marca" />
                            <asp:ListItem Text="Categoria" />
                        </asp:DropDownList>
                    </div>
                </div>
                <%-- Criterio de filtro --%>
                <div class="col-3">
                    <div class="mb-3">
                        <asp:Label Text="Criterio" runat="server" />
                        <asp:DropDownList AutoPostBack="true" ID="ddlCriterio" CssClass="form-control" runat="server">
                        </asp:DropDownList>
                    </div>
                </div>
                <%-- Texto para filtrar --%>
                <div class="col-3">
                    <div class="mb-3">
                        <asp:Label Text="Filtro" runat="server" />
                        <asp:TextBox runat="server" ID="txtFiltroAvanzado" CssClass="form-control" />
                    </div>
                </div>
                <%-- Botón para buscar --%>
                <div class="row">
                    <div class="col-3">
                        <div class="mb-3">
                            <asp:Button Text="Buscar" OnClick="btnBuscar_Click" CssClass="btn btn-primary" ID="btnBuscar" runat="server" />
                        </div>
                    </div>
                </div>
            </div>
            <% } %>

            <asp:GridView ID="dgvArticulos"
                runat="server"
                DataKeyNames="Id"
                AutoGenerateColumns="false"
                AllowPaging="true"
                PageSize="6"
                OnPageIndexChanging="dgvArticulos_PageIndexChanging"
                OnSelectedIndexChanged="dgvArticulos_SelectedIndexChanged"
                CssClass="table table-hover align-middle mb-0">

                <HeaderStyle CssClass="table-primary text-dark" />
                <RowStyle CssClass="bg-white" />
                <PagerStyle CssClass="mt-3" HorizontalAlign="Center" />

                <Columns>
                    <asp:BoundField HeaderText="Código" DataField="Codigo" />

                    <asp:BoundField HeaderText="Nombre" DataField="Nombre" />

                    <asp:BoundField HeaderText="Marca" DataField="Marca.Descripcion" />

                    <asp:BoundField HeaderText="Categoría" DataField="Categoria.Descripcion" />

                    <asp:BoundField HeaderText="Precio" DataField="Precio"
                        DataFormatString="{0:C}" />

                    <asp:CommandField HeaderText="Acción"
                        ShowSelectButton="true"
                        SelectText="Modificar"
                        ControlStyle-CssClass="btn btn-sm btn-primary fw-semibold" />
                </Columns>
            </asp:GridView>
            <br />
            <%--Botón para agregar articulo--%>
            <asp:Button 
                Text="Agregar" 
                runat="server" 
                OnClick="btnAgregar_Click" 
                ID="btnAgregar" 
                CssClass="btn btn-primary fw-semibold" />
        </div>

    </div>

</asp:Content>
