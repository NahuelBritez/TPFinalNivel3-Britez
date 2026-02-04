<%@ Page Title="" Language="C#" MasterPageFile="~/Site.Master" AutoEventWireup="true" CodeBehind="Perfil.aspx.cs" Inherits="Proyecto_final.Profile" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <div class="container py-4">
        <div class="row justify-content-center">
            <div class="col-lg-8">

                <div class="bg-white rounded-4 shadow-sm p-4 p-md-5">

                    <div class="d-flex align-items-center justify-content-between mb-4">
                        <div>
                            <h2 class="fw-bold text-primary mb-1">Mi Perfil</h2>
                            <p class="text-muted mb-0">Actualizá tu nombre, apellido y foto de perfil.</p>
                        </div>
                    </div>

                    <div class="row g-4 align-items-start">

                        <%-- preview avatar --%>
                        <div class="col-md-4 text-center">
                            <asp:Image ID="imgAvatarPreview" runat="server"
                                CssClass="img-fluid rounded-circle shadow-sm border"
                                Style="width: 140px; height: 140px; object-fit: cover;"
                                ImageUrl="https://via.placeholder.com/64" AlternateText="Avatar" />
                        </div>

                        <%-- Formulario --%>
                        <div class="col-md-8">

                            <div class="mb-3">
                                <label for="txtUrlImagen" class="form-label fw-semibold"> Imagen de Perfil</label>
                                <input type="file" id="txtUrlImagen" runat="server" class="form-control" />
                            </div>

                            <div class="mb-3">
                                <label for="txtNombre" class="form-label fw-semibold">Nombre</label>
                                <asp:TextBox ID="txtNombre" runat="server"
                                    CssClass="form-control rounded-3"
                                    placeholder="Tu nombre" />
                            </div>

                            <div class="mb-3">
                                <label for="txtApellido" class="form-label fw-semibold">Apellido</label>
                                <asp:TextBox ID="txtApellido" runat="server"
                                    CssClass="form-control rounded-3"
                                    placeholder="Tu apellido" />
                            </div>

                            <%-- Botón volver al home y guardar --%>
                            <div class="d-flex justify-content-end gap-2 mt-4">
                                <a href="<%= ResolveUrl("~/Default.aspx") %>" class="btn btn-outline-primary fw-semibold rounded-3">
                                    Cancelar
                                </a>

                                <asp:Button ID="btnGuardar" runat="server"
                                    Text="Guardar cambios"
                                    CssClass="btn btn-primary fw-semibold rounded-3 shadow-sm"
                                    OnClick="btnGuardar_Click" />
                            </div>

                        </div>
                    </div>

                </div>

            </div>
        </div>
    </div>
</asp:Content>
