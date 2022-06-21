<%@ Page Title="" Language="C#" MasterPageFile="~/MasterPageAdmin.Master" AutoEventWireup="true" CodeBehind="usuarios.aspx.cs" Inherits="WEB.modulos.admin.usuarios.usuarios" %>

<asp:Content ID="Content1" ContentPlaceHolderID="CPH_HEAD" runat="server">

    <link href="<%= ResolveClientUrl("~/Content/dataTables.bootstrap.min.css") %>" rel="stylesheet" type="text/css" />
    <script src="<%= ResolveClientUrl("~/Scripts/jquery.dataTables.min.js") %>" type="text/javascript"></script>
    <script src="<%= ResolveClientUrl("~/Scripts/dataTables.bootstrap.min.js") %>" type="text/javascript"></script>
    <script src="usuarios.js"></script>
</asp:Content>

<asp:Content ID="Content2" ContentPlaceHolderID="CPH_BODY" runat="server">
    <div id="opciones" class="container-fluid text-center bg-grey" style="background: none;">
        <h2><strong>Listado de Usuarios</strong></h2>

        <div id="content"></div>
        <table id="listaUsuarios" class="table table-striped" width="100%"></table>
    </div>

    <span></span>

    <p class="bg-info">Elija una de las siguientes operaciones para realizar</p>
    <button type="button" class="btn btn-primary">Agregar nuevo</button>
    <button type="button" class="btn btn-info">Ver</button>
    <button type="button" class="btn btn-warning">Editar</button>
    <button type="button" class="btn btn-danger">Eliminar</button>
</asp:Content>
