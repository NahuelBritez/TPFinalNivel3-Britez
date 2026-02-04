<%@ Page Title="" Language="C#" MasterPageFile="~/Auth.Master" AutoEventWireup="true" CodeBehind="Registro.aspx.cs" Inherits="Proyecto_final.Pages.Registro" %>
<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        /* Sin !important para no romper el display:none de los validators */
        .validator-msg { display: block; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
    <!-- Botón volver arriba izquierda -->
    <a href="<%= ResolveUrl("~/Default.aspx") %>"
        class="btn btn-primary shadow-sm position-absolute m-3">
         Volver
    </a>

    <div class="d-flex justify-content-center align-items-center vh-100" style="background-color: #ffffff;">

        <div class="bg-white p-5 rounded-4 shadow" style="width: 100%; max-width: 420px;">

            <h3 class="text-center fw-bold text-primary mb-4">Registrarse</h3>

            <%-- Email --%>
            <div class="mb-3">
                <label class="form-label fw-semibold">Email</label>

                <asp:TextBox runat="server" ID="txtEmail" CssClass="form-control rounded-3" />

                <asp:RequiredFieldValidator
                    ID="rfvEmail"
                    runat="server"
                    ControlToValidate="txtEmail"
                    ErrorMessage="Este campo es obligatorio."
                    CssClass="text-danger small mt-1 validator-msg"
                    Display="Dynamic"
                    SetFocusOnError="true" />

                <asp:RegularExpressionValidator
                    ID="revEmail"
                    runat="server"
                    ControlToValidate="txtEmail"
                    ErrorMessage="Formato de email incorrecto."
                    ValidationExpression="^[^@\s]+@[^@\s]+\.[^@\s]+$"
                    CssClass="text-danger small mt-1 validator-msg"
                    Display="Dynamic"
                    SetFocusOnError="true" />
            </div>

            <%-- Contraseña --%>
            <div class="mb-4">
                <label class="form-label fw-semibold">Contraseña</label>

                <asp:TextBox runat="server" ID="txtPass" TextMode="Password" CssClass="form-control rounded-3" />

                <asp:RequiredFieldValidator
                    ID="rfvPass"
                    runat="server"
                    ControlToValidate="txtPass"
                    ErrorMessage="Debe ingresar una contraseña."
                    CssClass="text-danger small mt-1 validator-msg"
                    Display="Dynamic"
                    SetFocusOnError="true" />
            </div>

            <%-- Botón Registrarse --%>
            <asp:Button
                ID="btnRegistro"
                runat="server"
                Text="Registrarse"
                CssClass="btn btn-primary w-100 fw-semibold rounded-3 shadow-sm"
                OnClick="btnRegistro_Click" />

            <%-- separador con texto --%>
            <div class="text-center my-4 position-relative">
                <hr />
                <span class="bg-white px-2 position-absolute top-50 start-50 translate-middle text-muted small">
                    ¿Ya estás registrado?
                </span>
            </div>

            <%-- Link a login (antes estaba apuntando a Registro) --%>
            <div class="text-center">
                <a href="<%= ResolveUrl("~/Pages/Login.aspx") %>"
                    class="fw-semibold text-decoration-none text-primary">
                    Ingresar
                </a>
            </div>

        </div>
    </div>

</asp:Content>
