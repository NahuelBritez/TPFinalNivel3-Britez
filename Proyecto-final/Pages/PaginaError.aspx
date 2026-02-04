<%@ Page Title="" Language="C#" MasterPageFile="~/Auth.Master" AutoEventWireup="true" CodeBehind="PaginaError.aspx.cs" Inherits="Proyecto_final.Pages.PaginaError" %>

<asp:Content ID="Content1" ContentPlaceHolderID="head" runat="server">
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="ContentPlaceHolder1" runat="server">

    <div class="container py-5">

        <h2 class="fw-bold text-primary mb-1">Ocurrió un error</h2>
        <p class="text-muted mb-4">Algo salió mal al procesar tu solicitud.</p>

        <%-- Mensaje de error --%>
        <div class="alert alert-primary rounded-4 border-0 shadow-sm">
            <div class="fw-semibold mb-1">Detalle</div>
            <asp:Label ID="lblError" runat="server" CssClass="d-block text-dark"></asp:Label>
        </div>

        <%-- Botón volver atras y volver al home --%>
        <div class="d-flex gap-2 justify-content-end mt-4">
            <a href="javascript:void(0)" onclick="volverAtras()" class="btn btn-outline-primary fw-semibold rounded-3">← Volver
            </a>

            <a href="<%= ResolveUrl("~/Default.aspx") %>" class="btn btn-primary fw-semibold rounded-3 shadow-sm">Ir al inicio
            </a>
        </div>

    </div>

    <script>
        function volverAtras() {
            if (window.history.length > 1) {
                window.history.back();
            } else {
                window.location.href = '<%= ResolveUrl("~/Default.aspx") %>';
            }
        }
    </script>

</asp:Content>
