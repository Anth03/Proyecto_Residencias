<%@ Page Language="C#" MasterPageFile="~/MasterPageAdmin.Master" AutoEventWireup="true" CodeBehind="residentes.aspx.cs" Inherits="WEB.modulos.admin.residentes.residentes" %>

<asp:Content ID="ContentHead" ContentPlaceHolderID="CPH_HEAD" runat="server">

    <style type="text/css">
        .panel-residentes {
            border: 2px solid #1B427A;
            border-radius: 5px;
            margin-bottom: 20px;
        }

        .panel-residentes .panel-heading {
            background-color: #1B427A;
            color: white;
            font-weight: bold;
            font-size: 13pt;
        }

        .tabla-residentes thead {
            background-color: #1B427A;
            color: white;
        }

        .tabla-residentes thead th {
            vertical-align: middle;
            text-align: center;
        }

        .tabla-residentes tbody td {
            vertical-align: middle;
        }

        .nav-tabs > li.active > a,
        .nav-tabs > li.active > a:hover,
        .nav-tabs > li.active > a:focus {
            border-top: 3px solid #1B427A;
            color: #1B427A;
            font-weight: bold;
        }

        .tab-content {
            border: 1px solid #ddd;
            border-top: none;
            padding: 20px;
            background-color: #fff;
        }

        .btn-consultar-res {
            background-color: #1B427A;
            color: white;
            border: none;
        }

        .btn-consultar-res:hover {
            background-color: #142d52;
            color: white;
        }

        .label-vigente    { background-color: #1B427A; }
        .label-egresado   { background-color: #28a745; }
        .label-baja       { background-color: #dc3545; }
        .label-desconocido{ background-color: #6c757d; }

        .contador-resultados {
            color: #1B427A;
            font-weight: bold;
            margin-bottom: 10px;
            font-size: 11pt;
        }

        .sin-resultados {
            text-align: center;
            color: #888;
            padding: 30px 0;
            font-size: 12pt;
        }

        #divCargando {
            text-align: center;
            padding: 30px 0;
            color: #1B427A;
            font-size: 12pt;
        }
    </style>

    <script src="residentes.js"></script>

</asp:Content>

<asp:Content ID="ContentBody" ContentPlaceHolderID="CPH_BODY" runat="server">

    <div class="container-fluid" style="margin-top: 30px; margin-bottom: 60px;">

        <div style="border-bottom: 3px solid #1B427A; margin-bottom: 20px; padding-bottom: 10px;">
            <h2 style="color: #1B427A; margin: 0;"><strong>MÓDULO DE RESIDENTES PROFESIONALES</strong></h2>
            <p style="color: #666; margin: 5px 0 0 0;">Consulta de alumnos en proceso de residencias y egresados.</p>
        </div>

        <!-- Panel de filtros -->
        <div class="panel panel-residentes">
            <div class="panel-heading">
                <i class="glyphicon glyphicon-filter"></i> Filtros de búsqueda
            </div>
            <div class="panel-body">
                <div class="row">
                    <div class="col-sm-5">
                        <label style="color: #1B427A; font-weight: bold;">Carrera:</label>
                        <select id="cbCarrera" class="form-control">
                            <option value="">-- Todas las carreras --</option>
                        </select>
                    </div>
                    <div class="col-sm-4">
                        <label style="color: #1B427A; font-weight: bold;">Buscar alumno:</label>
                        <input type="text" id="txtBuscar" class="form-control" placeholder="No. Control o Nombre..." />
                    </div>
                    <div class="col-sm-3" style="padding-top: 25px;">
                        <button class="btn btn-consultar-res" onclick="consultar()">
                            <i class="glyphicon glyphicon-search"></i> Consultar
                        </button>
                        <button class="btn btn-default" style="margin-left: 8px;" onclick="limpiarFiltros()">
                            <i class="glyphicon glyphicon-remove"></i> Limpiar
                        </button>
                    </div>
                </div>
            </div>
        </div>

        <!-- Tabs -->
        <ul class="nav nav-tabs" id="tabsResidentes">
            <li class="active">
                <a href="#tabEnResidencias" data-toggle="tab">
                    <i class="glyphicon glyphicon-education"></i> En Residencias (Sem. 9+)
                </a>
            </li>
            <li>
                <a href="#tabEgresados" data-toggle="tab">
                    <i class="glyphicon glyphicon-ok-circle"></i> Egresados
                </a>
            </li>
        </ul>

        <div class="tab-content">

            <!-- Tab: En Residencias -->
            <div id="tabEnResidencias" class="tab-pane active">
                <div id="cargandoResidencias" style="display: none;">
                    <div id="divCargando">
                        <i class="glyphicon glyphicon-refresh"></i> Cargando datos...
                    </div>
                </div>
                <div id="contadorResidencias" class="contador-resultados"></div>
                <div class="table-responsive">
                    <table class="table table-striped table-bordered table-hover tabla-residentes">
                        <thead>
                            <tr>
                                <th style="width: 40px;">#</th>
                                <th>No. Control</th>
                                <th>Nombre</th>
                                <th>Carrera</th>
                                <th style="width: 80px;">Semestre</th>
                                <th style="width: 120px;">Estatus</th>
                                <th style="width: 100px;">Año Ingreso</th>
                            </tr>
                        </thead>
                        <tbody id="tbodyResidencias">
                            <tr>
                                <td colspan="7" class="sin-resultados">
                                    Selecciona los filtros y presiona <strong>Consultar</strong>.
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>

            <!-- Tab: Egresados -->
            <div id="tabEgresados" class="tab-pane">
                <div id="cargandoEgresados" style="display: none;">
                    <div id="divCargandoEgr">
                        <i class="glyphicon glyphicon-refresh"></i> Cargando datos...
                    </div>
                </div>
                <div id="contadorEgresados" class="contador-resultados"></div>
                <div class="table-responsive">
                    <table class="table table-striped table-bordered table-hover tabla-residentes">
                        <thead>
                            <tr>
                                <th style="width: 40px;">#</th>
                                <th>No. Control</th>
                                <th>Nombre</th>
                                <th>Carrera</th>
                                <th style="width: 80px;">Semestre</th>
                                <th style="width: 120px;">Estatus</th>
                                <th style="width: 100px;">Año Ingreso</th>
                            </tr>
                        </thead>
                        <tbody id="tbodyEgresados">
                            <tr>
                                <td colspan="7" class="sin-resultados">
                                    Selecciona los filtros y presiona <strong>Consultar</strong>.
                                </td>
                            </tr>
                        </tbody>
                    </table>
                </div>
            </div>

        </div>

    </div>

</asp:Content>
