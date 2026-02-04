<%@ Page Title="" Language="C#" MasterPageFile="~/Auth.Master" AutoEventWireup="true" CodeBehind="Login.aspx.cs" Inherits="Proyecto_final.Login" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
    <style>
        .validator-msg { display: block; }
    </style>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">
     <%--Botón volver --%>
    <a href="<%= ResolveUrl("~/Default.aspx") %>"
        class="btn btn-primary shadow-sm position-absolute m-3"> Volver
    </a>

    
    <div class="d-flex justify-content-center align-items-center vh-100" style="background-color: #ffffff;">

        <!-- Caja login -->
        <div class="bg-white p-5 rounded-4 shadow" style="width: 100%; max-width: 420px;">

            <h3 class="text-center fw-bold text-primary mb-4">Iniciar Sesión</h3>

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
                    ErrorMessage="Ingrese una contraseña para continuar."
                    CssClass="text-danger small mt-1 validator-msg"
                    Display="Dynamic"
                    SetFocusOnError="true" />
            </div>

            <%-- Botón Ingresar --%>
            <asp:Button
                ID="btnLogin"
                runat="server"
                Text="Ingresar"
                CssClass="btn btn-primary w-100 fw-semibold rounded-3 shadow-sm"
                OnClick="btnLogin_Click" />

            <%-- Separador con texto --%>
            <div class="text-center my-4 position-relative">
                <hr />
                <span class="bg-white px-2 position-absolute top-50 start-50 translate-middle text-muted small">
                    ¿No estás registrado?
                </span>
            </div>

            <%-- Link a registro --%>
            <div class="text-center">
                <a href="<%= ResolveUrl("~/Pages/Registro.aspx") %>"
                    class="fw-semibold text-decoration-none text-primary">
                    Registrarse
                </a>
            </div>

        </div>
    </div>

</asp:Content>
