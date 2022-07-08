<%@ Page Language="C#" AutoEventWireup="true" MasterPageFile="~/MasterPageAdmin.Master"  CodeBehind="bd_import.aspx.cs" Inherits="WEB.modulos.BDimport.BDimport" %>


<asp:Content ID="Content1" ContentPlaceHolderID="CPH_HEAD" runat="server">
    <style type="text/css">
        #load {
            height: 199px;
            width: 199px;
        }
    </style>
</asp:Content>
<asp:Content ID="Content2" ContentPlaceHolderID="CPH_BODY" runat="server">
    <form id="form2" runat="server" >
        <asp:ScriptManager ID="ScriptManager1" runat="server">
            <Services>
                <asp:ServiceReference Path="~/webservices/wsImportacion.asmx" />
            </Services>
        </asp:ScriptManager>
    </form>
    <div id="opciones" class="container-fluid text-center bg-grey" style="background:none;">
        <div class="row text-center">
            <div class="col-sm-2"></div><div class="col-sm-2"></div>
            <div class="col-sm-4">
                <div id="accesoAdministrarUsuarios" runat="server" class="thumbnail">                                  
                    <img alt="" id="load" src="../../imgs/base-datos.png"/>
                    <h4><strong>Importar datos desde SICE</strong></h4>             
                    <button id="btnEntrar" class="btn btn-lg btn-primary btn-block" type="button" onclick="importarDatos()" >Importar</button>                                            
                    <div class="alert alert-info">
                     Se importaran los datos de la base de datos de SICE
                    </div>
                </div>
            </div>
            <div class="col-sm-4">
            </div>
            <div class="col-sm-2"></div>
        </div>
    </div>
    <script src="db_import.js"></script>
    <script src="../../Scripts/dialogosjQuery.js"></script>
</asp:Content>
