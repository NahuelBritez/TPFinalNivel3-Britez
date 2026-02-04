<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="FormularioArticulo.aspx.cs" Inherits="Proyecto_final.Pages.FormularioArticulo" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <asp:ScriptManager ID="ScriptManager1" runat="server" />

    <style>
        .form-card {
            background: #fff;
            border: 1px solid rgba(13,110,253,.14);
            border-radius: 18px;
            box-shadow: 0 10px 24px rgba(0,0,0,.06);
            padding: 22px;
        }

        .form-title {
            font-weight: 800;
            color: #0b5ed7;
            margin: 0;
        }

        .form-subtitle {
            color: #6c757d;
            margin: 0;
            font-size: .95rem;
        }

        .form-label {
            font-weight: 600;
            color: #1f2937;
            margin-bottom: 6px;
        }

        .form-control, .form-select {
            border-radius: 12px;
            border-color: rgba(0,0,0,.14);
            box-shadow: none;
        }

        .form-control:focus, .form-select:focus {
            border-color: rgba(11,94,215,.55);
            box-shadow: 0 0 0 .2rem rgba(11,94,215,.15);
        }

        .btn {
            border-radius: 12px;
            font-weight: 600;
        }

        .img-box {
            background: #f6f9ff;
            border: 1px solid rgba(13,110,253,.14);
            border-radius: 18px;
            padding: 14px;
            display: flex;
            justify-content: center;
            align-items: center;
            min-height: 260px;
        }

        .img-box img {
            max-width: 100%;
            max-height: 280px;
            object-fit: contain;
            display: block;
            border-radius: 14px;
        }

        .helper {
            color: #6c757d;
            font-size: .875rem;
            margin-top: 6px;
        }

        .validator-msg {
            display: block;
            margin-top: .35rem;
            font-size: .875rem;
            color: #dc3545;
        }

        .soft-divider {
            height: 1px;
            background: rgba(0,0,0,.06);
            margin: 14px 0 18px;
        }
    </style>

    <div class="container py-3">
        <div class="form-card">

            <div class="d-flex align-items-start justify-content-between">
                <div>
                    <h4 class="form-title">Formulario de Artículo</h4>
                    <p class="form-subtitle">Completá los datos y guardá los cambios.</p>
                </div>
            </div>

            <div class="soft-divider"></div>

            <div class="row g-4">
               <%--  Columna izquierda --%>
                <div class="col-12 col-lg-6">

                    <div class="mb-3">
                        <label for="txtCodigo" class="form-label">Código</label>
                        <asp:TextBox runat="server" ID="txtCodigo" CssClass="form-control" />
                        <asp:RequiredFieldValidator
                            ID="rfvCodigo"
                            runat="server"
                            ControlToValidate="txtCodigo"
                            ErrorMessage="Este campo no puede quedar vacío."
                            Display="Dynamic"
                            CssClass="validator-msg" />
                    </div>

                    <div class="mb-3">
                        <label for="txtNombre" class="form-label">Nombre</label>
                        <asp:TextBox runat="server" ID="txtNombre" CssClass="form-control" />
                        <asp:RequiredFieldValidator
                            ID="rfvNombre"
                            runat="server"
                            ControlToValidate="txtNombre"
                            ErrorMessage="Este campo no puede quedar vacío."
                            Display="Dynamic"
                            CssClass="validator-msg" />
                    </div>

                    <div class="mb-3">
                        <label for="txtPrecio" class="form-label">Precio</label>
                        <asp:TextBox runat="server" ID="txtPrecio" CssClass="form-control" />

                        <asp:RequiredFieldValidator
                            runat="server"
                            ControlToValidate="txtPrecio"
                            ErrorMessage="Este campo no puede quedar vacío."
                            Display="Dynamic"
                            CssClass="validator-msg" />

                        <asp:RangeValidator
                            runat="server"
                            ControlToValidate="txtPrecio"
                            MinimumValue="0"
                            MaximumValue="999999999"
                            Type="Double"
                            ErrorMessage="El valor no puede ser menor a 0."
                            Display="Dynamic"
                            CssClass="validator-msg" />

                        <asp:RegularExpressionValidator
                            runat="server"
                            ControlToValidate="txtPrecio"
                            ValidationExpression="^\d+([.,]\d+)?$"
                            ErrorMessage="Ingresá solo números."
                            Display="Dynamic"
                            CssClass="validator-msg" />
                    </div>

                    <div class="mb-3">
                        <label for="ddlMarca" class="form-label">Marca</label>
                        <asp:DropDownList ID="ddlMarca" CssClass="form-select" runat="server"></asp:DropDownList>
                    </div>

                    <div class="mb-3">
                        <label for="ddlCategoria" class="form-label">Categoría</label>
                        <asp:DropDownList ID="ddlCategoria" CssClass="form-select" runat="server"></asp:DropDownList>
                    </div>

                    <div class="d-flex flex-wrap gap-2 align-items-center mt-3">
                        <asp:Button 
                            Text="Aceptar" 
                            ID="btnAceptar" 
                            OnClick="btnAceptar_Click" 
                            CssClass="btn btn-primary px-4" 
                            runat="server" />
                      
                        <a href="Articulos.aspx" class="btn btn-outline-primary px-4">Cancelar</a>

                        <%-- Boton de eliminacion --%>
                        <%if (Request.QueryString["id"] != null)
                            { %>
                        <asp:UpdatePanel runat="server">
                            <ContentTemplate>
                                <asp:Button 
                                    Text="Eliminar" 
                                    ID="btnEliminar" 
                                    OnClick="btnEliminar_Click" 
                                    CssClass="btn btn-danger px-4" 
                                    runat="server" />

                                <% if (confirmaEliminacion)
                                    { %>
                                <div class="w-100"></div>
                                <div class="d-flex flex-wrap gap-2 align-items-center mt-2">
                                    <asp:CheckBox Text="Confirmar eliminación" ID="chkConfirmarEliminacion" runat="server" />
                                    <asp:Button 
                                        Text="Eliminar" 
                                        ID="btnEliminarConfirmado" 
                                        OnClick="btnEliminarConfirmado_Click" 
                                        CssClass="btn btn-outline-danger px-4" 
                                        runat="server" />
                                </div>
                                <% } %>
                            </ContentTemplate>
                        </asp:UpdatePanel>
                        <% } %>
                    </div>

                </div>

                <%-- Columna derecha --%>
                <div class="col-12 col-lg-6">

                    <div class="mb-3">
                        <label for="txtDescripcion" class="form-label">Descripción</label>
                        <asp:TextBox runat="server" ID="txtDescripcion" TextMode="MultiLine"
                            CssClass="form-control" Style="resize: none; height: 120px;" />
                    </div>

                    <asp:UpdatePanel ID="UpdatePanel1" runat="server">
                        <ContentTemplate>

                            <div class="mb-2">
                                <label for="txtImagenUrl" class="form-label">URL de Imagen</label>
                                <asp:TextBox runat="server" ID="txtImagenUrl" OnTextChanged="txtImagenUrl_TextChanged"
                                    CssClass="form-control" AutoPostBack="true" />
                                <div class="helper">Pegá una URL directa a una imagen para previsualizar.</div>
                            </div>

                            <div class="img-box mt-3">
                                <asp:Image
                                    ImageUrl="https://static.vecteezy.com/system/resources/previews/004/141/669/non_2x/no-photo-or-blank-image-icon-loading-images-or-missing-image-mark-image-not-available-or-image-coming-soon-sign-simple-nature-silhouette-in-frame-isolated-illustration-vector.jpg"
                                    ID="imgArticulo" runat="server" />
                            </div>

                        </ContentTemplate>
                    </asp:UpdatePanel>

                </div>
            </div>

        </div>
    </div>

</asp:Content>
