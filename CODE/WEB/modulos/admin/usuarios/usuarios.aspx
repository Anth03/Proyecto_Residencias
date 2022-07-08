<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPageAdmin.Master" AutoEventWireup="true" CodeBehind="usuarios.aspx.cs" Inherits="WEB.modulos.admin.usuarios.usuarios" %>

<asp:Content ID="Content1" ContentPlaceHolderID="CPH_HEAD" runat="server">

    <link href="<%= ResolveClientUrl("../../../Content/dataTables.bootstrap.min.css") %>" rel="stylesheet" type="text/css" />

</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="CPH_BODY" runat="server">
    
    <form id="frm" class="form-horizontal" role="form" runat="server" >
        <asp:ScriptManager ID="sm1" runat="server">
            <Services>
                <asp:ServiceReference Path="~/webservices/wsUsuarios.asmx" />
            </Services>
        </asp:ScriptManager>
    </form>         

    <div id="content" class="container">
        <h3 class="text-center">Listado de Usuarios</h3>
        <button id="btnAgregar" type="button" onclick="onInsertar()" class="btn btn-success"><i class="glyphicon glyphicon-plus" aria-hidden="true"></i> Nuevo Usuario</button>
        <br /><br />
        <table id="listado" class="table table-striped" style="width:100%;"></table>
    </div>


    <script src="<%= ResolveClientUrl("~/Scripts/jquery.dataTables.min.js") %>" type="text/javascript"></script>
    <script src="<%= ResolveClientUrl("~/Scripts/dataTables.bootstrap.min.js") %>" type="text/javascript"></script>
    <script src="<%= ResolveClientUrl("~/Scripts/dialogosjQuery.js") %>" type="text/javascript"> </script>
    <script src=""></script>
    <script src="usuarios.js"></script>

</asp:Content>
