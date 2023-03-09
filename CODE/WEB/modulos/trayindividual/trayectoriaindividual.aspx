<%@ Page Language="C#" MasterPageFile="~/MasterPageUsers.Master" AutoEventWireup="true" CodeBehind="trayectoriaindividual.aspx.cs" Inherits="WEB.modulos.trayindividual.trayectoriaindividual" %>

<asp:Content ID="Content1" ContentPlaceHolderID="CPH_HEAD" runat="server">
    <style type="text/css">
        #load {
            height: 199px;
            width: 199px;
        }

        hr.new1 {
            border: 2px solid #1b427a;
            border-radius: 5px;
        }

        hr.new2 {
            border: 5px solid #1b427a;
            border-radius: 5px;
        }

        .flexbox {
            display: flex;
            height: 100px;
            width: 200px;
            background: #ffff99;
            color: #333;
        }

        .margin-auto__content {
            margin: auto;
        }

        #tablakardex {
            height: 66px;
            width: 77px;
        }

        .hr-sect {
            display: flex;
            flex-basis: 100%;
            align-items: center;
            color: rgba(0, 0, 0, 0.35);
            margin: 8px 0px;
        }

            .hr-sect:before,
            .hr-sect:after {
                content: "";
                flex-grow: 1;
                background: rgba(0, 0, 0, 0.35);
                height: 1px;
                font-size: 0px;
                line-height: 0px;
                margin: 0px 8px;
            }
    </style>
</asp:Content>
<asp:Content ID="Content8" ContentPlaceHolderID="CPH_BODY" runat="server">
    <form id="form1" runat="server">
        <asp:ScriptManager ID="ScriptManager1" runat="server">
            <Services>
                <asp:ServiceReference Path="~/webservices/wsTrayectoriaIndividual.asmx" />
            </Services>
        </asp:ScriptManager>
        <div id="opciones" class="container-fluid text-center bg-grey" style="background: none;">
            <h2><strong>Trayectoria Individual</strong></h2>
            <br />
            <br />
            <div class="container">
                <div class="row">
                    <div class="col-md-6">
                        <div class="form-horizontal">
                            <div class="form-group">
                                <div class="input-group">
                                    <span class="input-group-addon" id="sizing-addon2">Número de Control:</span>
                                    <%--<input id="NoControl" type="text" class="form-control" placeholder="Numero de Control" value="<%=Request["matricula"] != null? Request["matricula"]: "" %>"/>--%>
                                    <input id="NoControl" type="text" class="form-control" placeholder="Numero de Control" value="<%= Request.QueryString["matricula"] %>"/>
                                    <span class="input-group-btn">
                                        <button class="btn btn-primary" type="button" onclick="boton()" id="btnConsultar">Consultar</button>
                                    </span>
                                </div>
                            </div>
                        </div>
                    </div>
                    <div class="col-md-6">
                        <div class="form-horizontal">
                            <div class="form-group">
                                <h4 id="NombreAL">.......................................</h4>
                            </div>
                        </div>
                    </div>
                </div>
            </div>
            <p>&nbsp;</p>
            <p></p>
            <h4 style="text-align: left"><strong>Información academica</strong></h4>
            <hr class="new1">
            <div class="container-fluid">
                <div class="col-xs-4">
                    <div class="form-horizontal">
                        <div class="form-group">
                            <label class="col-sm-4 control-label">Semestre:</label>
                            <div class="col-sm-8">
                                <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="txtsemestre" aria-describedby="Semestre" placeholder="Semestre">
                            </div>
                        </div>
                        <div class="form-group">
                            <label class="col-sm-4 control-label">Carrera:</label>
                            <div class="col-sm-8">
                                <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="txtCarrera" aria-describedby="carrera" placeholder="Carrera">
                            </div>
                        </div>
                        <div class="form-group">
                            <label class="col-sm-4 control-label">Periodo de ingreso:</label>
                            <div class="col-sm-8">
                                <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="txtperiodo" aria-describedby="Periodo" placeholder="Periodo de ingreso">
                            </div>
                        </div>
                        <div class="form-group">
                            <label class="col-sm-4 control-label">Año de ingreso:</label>
                            <div class="col-sm-8">
                                <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="txtañoIngreso" aria-describedby="añoIngreso" placeholder="Año de ingreso">
                            </div>
                        </div>
                        <div class="form-group">
                            <label class="col-sm-4 control-label">Créditos mín./Semestre:</label>
                            <div class="col-sm-8">
                                <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="txtMinSem" aria-describedby="Créditos minimos" placeholder="Créditos mínimos por semestre:">
                            </div>
                        </div>
                        <div class="form-group">
                            <label class="col-sm-4 control-label">Créditos máx./Semestre:</label>
                            <div class="col-sm-8">
                                <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="txtMaxSem" aria-describedby="Créditos maximo" placeholder="Créditos máximos por semestre:">
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-xs-4">
                    <div class="form-horizontal">
                        <div class="form-group">
                            <label class="col-sm-4 control-label">Inscrito vigente:</label>
                            <div class="col-sm-8">
                                <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="txtinscrtoVigente" aria-describedby="InscrtoVigente" placeholder="Inscrito vigente">
                            </div>
                        </div>
                        <div class="form-group">
                            <label class="col-sm-4 control-label">Semestre actual:</label>
                            <div class="col-sm-8">
                                <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="txtsemestreActual" aria-describedby="semestreActual" placeholder="Semestre actual">
                            </div>
                        </div>
                        <div class="form-group">
                            <label class="col-sm-4 control-label">Semestres terminados:</label>
                            <div class="col-sm-8">
                                <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="txtsemTerminados" aria-describedby="semTerminados" placeholder="Semestres terminados">
                            </div>
                        </div>
                        <div class="form-group">
                            <label class="col-sm-4 control-label">Semestres disponibles:</label>
                            <div class="col-sm-8">
                                <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="txtsemDisponibles" aria-describedby="semDisponibles" placeholder="Semestres disponibles">
                            </div>
                        </div>
                    </div>
                </div>
                <div class="col-xs-3">
                    <img id="loadinchange4" src="../BDimport/imgs/loading.gif" />
                    <div id="TablaPromedio">
                        <canvas id="myChart3" width="600" height="380"></canvas>
                    </div>

                </div>
            </div>
            <h4 style="text-align: left"><strong>Kardex</strong></h4>
            <hr class="new1">
            <div style="text-align: center;" class="table-responsive">
                <table border="1" style="margin: 0 auto;" class="table table-bordered" id="table2"></table>
            </div>
            <h4 style="text-align: left"><strong>Trayectoria actual</strong></h4>
            <hr class="new1">
            <div class="hr-sect">Desempeño en el semestre inscrito</div>
            <img id="loadinchange" src="../BDimport/imgs/loading.gif" />

            <div style="text-align: center;" class="table-responsive" id="imgaoultar">
                <table border="1" style="margin: 0 auto; text-align: center;" class="table table-bordered" id="tblDesempeño">
                    <tr>
                        <th></th>
                        <th style="text-align: center;">1ero</th>
                        <th style="text-align: center;">2do</th>
                        <th style="text-align: center;">3ero</th>
                        <th style="text-align: center;">4to</th>
                        <th style="text-align: center;">5to</th>
                        <th style="text-align: center;">6to</th>
                        <th style="text-align: center;">7mo</th>
                        <th style="text-align: center;">8vo</th>
                        <th style="text-align: center;">9no</th>
                        <th style="text-align: center;">10mo</th>
                        <th style="text-align: center;">11vo</th>
                        <th style="text-align: center;">12vo</th>
                        <th style="text-align: center;">13vo</th>
                    </tr>
                    <tr>
                        <td style="width: 300px; word-wrap: break-word; text-align: center;">Asignaturas durante el semestre</td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Csem1"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Csem2"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Csem3"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Csem4"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Csem5"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Csem6"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Csem7"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Csem8"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Csem9"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Csem10"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Csem11"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Csem12"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Csem13"></td>
                    </tr>
                    <tr>
                        <td style="width: 300px; word-wrap: break-word; text-align: center;">Asignaturas aprobadas</td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Psem1"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Psem2"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Psem3"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Psem4"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Psem5"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Psem6"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Psem7"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Psem8"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Psem9"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Psem10"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Psem11"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Psem12"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Psem13"></td>
                    </tr>
                    <tr>
                        <td style="width: 300px; word-wrap: break-word; text-align: center;">Asignaturas reprobadas</td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Rsem1"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Rsem2"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Rsem3"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Rsem4"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Rsem5"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Rsem6"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Rsem7"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Rsem8"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Rsem9"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Rsem10"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Rsem11"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Rsem12"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Rsem13"></td>
                    </tr>
                    <tr>
                        <td style="width: 300px; word-wrap: break-word; text-align: center;">Promedio del semestre</td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Msem1"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Msem2"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Msem3"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Msem4"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Msem5"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Msem6"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Msem7"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Msem8"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Msem9"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Msem10"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Msem11"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Msem12"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Msem13"></td>
                    </tr>
                </table>
            </div>
            <div class="hr-sect">Avance en la retícula a la fecha</div>
            <img id="loadinchange2" src="../BDimport/imgs/loading.gif" />
            <div style="text-align: center;" class="table-responsive" id="imgaoultar2">
                <table border="1" style="margin: 0 auto; text-align: center;" class="table table-bordered" id="tblReticula">
                    <tr>
                        <td style="width: 300px; word-wrap: break-word; text-align: center;">Créditos programados en la retícula</td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="RetProg1"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="RetProg2"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="RetProg3"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="RetProg4"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="RetProg5"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="RetProg6"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="RetProg7"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="RetProg8"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="RetProg9"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="RetProg10"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="RetProg11"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="RetProg12"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="RetProg13"></td>
                    </tr>
                    <tr>
                        <td style="width: 300px; word-wrap: break-word; text-align: center;">Créditos inscritos</td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="CrdInscritos1"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="CrdInscritos2"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="CrdInscritos3"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="CrdInscritos4"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="CrdInscritos5"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="CrdInscritos6"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="CrdInscritos7">
                        </td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="CrdInscritos8"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="CrdInscritos9"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="CrdInscritos10"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="CrdInscritos11"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="CrdInscritos12"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="CrdInscritos13"></td>
                    </tr>
                    <tr>
                        <td style="width: 300px; word-wrap: break-word; text-align: center;">Créditos obtenidos</td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Ret1"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Ret2"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Ret3"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Ret4"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Ret5"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Ret6"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Ret7">
                        </td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Ret8"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Ret9"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Ret10"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Ret11"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Ret12"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Ret13"></td>
                    </tr>
                    <tr>
                        <td style="width: 300px; word-wrap: break-word; text-align: center;">% Créditos contabilizados/programados</td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Cont1"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Cont2"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Cont3"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Cont4"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Cont5"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Cont6"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Cont7"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Cont8"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Cont9"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Cont10"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Cont11"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Cont12"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="Cont13"></td>
                    </tr>
                </table>
            </div>
            <div class="hr-sect">Porcentaje de la carrera del alumno</div>
            <img id="loadinchange3" src="../BDimport/imgs/loading.gif" />

            <div style="text-align: center;" class="table-responsive" id="imgaoultar3">

                <table border="1" style="margin: 0 auto; text-align: center;" class="table table-bordered" id="tblporcentaje">
                    <tr>
                        <td style="width: 300px; word-wrap: break-word; text-align: center;">% Créditos programados/total en la carrera</td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="TotalCarrera1"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="TotalCarrera2"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="TotalCarrera3"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="TotalCarrera4"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="TotalCarrera5"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="TotalCarrera6"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="TotalCarrera7"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="TotalCarrera8"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="TotalCarrera9"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="TotalCarrera10"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="TotalCarrera11"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="TotalCarrera12"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="TotalCarrera13"></td>
                    </tr>
                    <tr>
                        <td style="width: 300px; word-wrap: break-word; text-align: center;">% Créditos contablizados/total en la carrera
                        </td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="ContabiTotal1"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="ContabiTotal2"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="ContabiTotal3"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="ContabiTotal4"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="ContabiTotal5"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="ContabiTotal6"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="ContabiTotal7"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="ContabiTotal8"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="ContabiTotal9"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="ContabiTotal10"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="ContabiTotal11"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="ContabiTotal12" aria-describedby="InscrtoVigente"></td>
                        <td>
                            <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="ContabiTotal13" aria-describedby="InscrtoVigente"></td>
                    </tr>
                </table>
                <br />
                <div class="container">
                    <div class="row">
                        <div class="col-lg-4">
                            <div class="form-horizontal">
                                <div class="form-group">
                                    <label class="col-sm-8 control-label">Créditos de la carrera:</label>
                                    <div class="col-sm-4">
                                        <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="txtCreditos" aria-describedby="Semestre">
                                    </div>
                                </div>

                                <div class="form-group">
                                    <label class="col-sm-8 control-label">Promedio de créditos prog/sem:</label>
                                    <div class="col-sm-4">
                                        <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="txtPrmProgSem" aria-describedby="añoIngreso">
                                    </div>
                                </div>
                                <div class="form-group">
                                    <label class="col-sm-8 control-label">Máx. de especiales permitidas:</label>
                                    <div class="col-sm-4">
                                        <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="txtMaxEspeciales" aria-describedby="añoIngreso">
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="col-lg-4">
                            <div class="form-horizontal">
                                <div class="form-group">
                                    <label class="col-sm-8 control-label">Créditos por aprobar:</label>
                                    <div class="col-sm-4">
                                        <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="txtCredAprob" aria-describedby="Semestre">
                                    </div>
                                </div>
                                <div class="form-group">
                                    <label class="col-sm-8 control-label">Promedio de créd./sem. disponibles:</label>
                                    <div class="col-sm-4">
                                        <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="txtPrmCrSem" aria-describedby="carrera">
                                    </div>
                                </div>
                                <div class="form-group">
                                    <label class="col-sm-8 control-label">Estado(Normal, Precaución):</label>
                                    <div class="col-sm-4">
                                        <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="txtEstado" aria-describedby="Periodo">
                                    </div>
                                </div>
                                <div class="form-group">
                                    <label class="col-sm-8 control-label">Situacion de rezago:</label>
                                    <div class="col-sm-4">
                                        <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="txtSituacionRezago" aria-describedby="añoIngreso">
                                    </div>
                                </div>
                                <div class="form-group">
                                    <label class="col-sm-8 control-label">Terminacion de carrera:</label>
                                    <div class="col-sm-4">
                                        <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="txtTermCarrera" aria-describedby="añoIngreso">
                                    </div>
                                </div>
                            </div>
                        </div>
                        <div class="col-lg-4">
                            <div class="form-horizontal">
                                <div class="form-group">
                                    <label class="col-sm-8 control-label">Cursos repetición acumulados:</label>
                                    <div class="col-sm-4">
                                        <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="txtRepAcumulado" aria-describedby="Semestre">
                                    </div>
                                </div>
                                <div class="form-group">
                                    <label class="col-sm-8 control-label">Cursos repetición por cursar:</label>
                                    <div class="col-sm-4">
                                        <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="txtRepPendiente" aria-describedby="carrera">
                                    </div>
                                </div>
                                <div class="form-group">
                                    <label class="col-sm-8 control-label">Cursos especiales acumulados:</label>
                                    <div class="col-sm-4">
                                        <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="txtEspAcumulado" aria-describedby="Periodo">
                                    </div>
                                </div>
                                <div class="form-group">
                                    <label class="col-sm-8 control-label">Cursos especiales por cursar:</label>
                                    <div class="col-sm-4">
                                        <input readonly="readonly" style="text-align: center;" type="text" class="form-control" id="txtEspPendientes" aria-describedby="añoIngreso">
                                    </div>
                                </div>

                            </div>

                        </div>
                    </div>
                </div>
            </div>
            <h4 style="text-align: left"><strong>Gráfica desempeño por asignatura</strong></h4>
            <hr class="new1">
            <h4>Asignaturas</h4>

            <div class="container">
                <div class="row">

                    <div class="col-md-1">
                    </div>
                    <div class="col-md-10">
                        <img id="loadinchange5" src="../BDimport/imgs/loading.gif" />
                        <div id="TablaPromedio2">
                            <canvas id="myChart" width="600" height="300"></canvas>
                        </div>
                    </div>
                    <div class="col-md-1">
                    </div>
                </div>
            </div>
            <h4 style="text-align: left"><strong>Gráficas de desempeño por créditos.</strong></h4>
            <hr class="new1">

            <h4>Porcentaje de créditos con respecto a créditos programados</h4>
            <div class="container">
                <div class="row">
                    <div class="col-md-1">
                    </div>
                    <div class="col-md-10">
                        <img id="loadinchange6" src="../BDimport/imgs/loading.gif" />
                        <div id="TablaPromedio3">
                            <canvas id="myChart2" width="600" height="300"></canvas>
                        </div>
                    </div>
                    <div class="col-md-1">
                    </div>
                </div>
            </div>

            <br />
            <br />
            <br />

            <h4>Número de créditos con respecto a créditos inscritos</h4>
            <div class="container">
                <div class="row">
                    <div class="col-md-1">
                    </div>
                    <div class="col-md-10">
                        <img id="loadinchange7" src="../BDimport/imgs/loading.gif" />
                        <div id="TablaPromedio4">
                            <canvas id="myChart4" width="600" height="300"></canvas>
                        </div>
                    </div>
                    <div class="col-md-1">
                    </div>
                </div>
            </div>
        </div>
        <link href="<%= ResolveClientUrl("~/Content/dataTables.bootstrap.min.css") %>" rel="stylesheet" type="text/css" />
        <script src="<%= ResolveClientUrl("~/Scripts/jquery.dataTables.min.js") %>" type="text/javascript"></script>
        <script src="<%= ResolveClientUrl("~/Scripts/dataTables.bootstrap.min.js") %>" type="text/javascript"></script>
        <script src="https://cdn.jsdelivr.net/npm/chart.js@3.7.1/dist/chart.min.js"></script>
        <script src="trayectoriaindividual.js"></script>
        <script src="../../Scripts/dialogosjQuery.js"></script>
    </form>

</asp:Content>
