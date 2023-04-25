<%@ Page Language="C#" MasterPageFile="~/MasterPageUsers.Master" AutoEventWireup="true" CodeBehind="trayectoriaGeneracional.aspx.cs" Inherits="WEB.modulos.trayGeneracional.trayectoriaGeneracional" %>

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

        #tablageneracional {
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

        .Absorcion {
            margin: 0 auto;
        }

        .consultar {
            padding-left: 240px;
            width: 150px;
            height: 50px;
            color: white;
            background-color: #1B427A
        }


        .doble {
            width: 78px;
        }

        td .doble {
            display: inline-grid;
            justify-content: space-between;
        }

        #segGeneracional {
            overflow-x: scroll;
            text-align: center;
        }

        .titulo {
            word-wrap: break-word;
            text-align: center;
            background-color: #E8EAEE;
        }

        .celda, .sem {
            width: 200px;
        }

        .principio {
            display: flex;
            justify-content: space-around;
            flex-wrap: wrap;
            width: 90%;
        }

        .thSemestre {
            width: 300px;
            height: 67px;
            word-wrap: break-word;
            text-align: center;
            font-weight: bolder;
            position: absolute;
            background-color: #e7e7e7;
        }

        .modal {
            position: fixed;
            top: 0;
            left: 0;
            right: 0;
            bottom: 0;
            display: flex;
            align-items: center;
            justify-content: center;
            padding: 1rem;
            background: rgba(0, 0, 0, 0.8);
            visibility: hidden;
            opacity: 0;
            transition: all 0.35s ease-in;
        }

        .modal-dialog {
            position: relative;
            max-width: 800px;
            max-height: 80vh;
            border-radius: 5px;
            background: #fff;
            overflow: auto;
            cursor: default;
        }

            .modal-dialog > * {
                padding: 1rem;
            }

        .amarillo {
            opacity: 0;
            position: absolute;
        }

        .engraverde {
            position: absolute;
            opacity: 0;
        }

        .letras {
            position: absolute;
            opacity: 0;
        }

        .borde {
            opacity: 0;
            position: absolute;
        }

        @keyframes anima {
            from {
                opacity: 1;
            }

            99% {
                transform: rotate(360deg);
                -ms-transform: rotate(360deg);
            }

            to {
                opacity: 0;
            }
        }

        @keyframes anima2 {
            0% {
                opacity: 0;
            }

            35% {
                opacity: 1;
            }

            40% {
                transform: rotate(360deg);
                -ms-transform: rotate(360deg);
            }

            50% {
                opacity: 1;
                transform: rotate(360deg);
            }

            60% {
                opacity: 1;
                transform: rotate(720deg);
            }

            70% {
                opacity: 1;
                transform: rotate(1080deg);
            }

            80% {
                opacity: 1;
                transform: rotate(1440deg);
            }

            90% {
                opacity: 1;
                transform: rotate(1800deg);
            }

            100% {
                opacity: 1;
                transform: rotate(2160deg);
            }
        }

        @keyframes anima3 {
            from {
                opacity: 0;
            }

            to {
                opacity: 1;
            }
        }

        @keyframes anima4 {
            from {
                opacity: 0;
            }

            to {
                opacity: 1;
            }
        }

        .modal-content {
            display: flex;
            justify-content: center;
            align-content: center;
            width: 100%;
            height: 350px;
        }

        .mensaje {
            position: absolute;
            bottom: 0;
            font-size: 25px;
            font-weight: bolder;
        }

        .auto-style1 {
            width: 300px;
            position: absolute;
            height: 42px;
        }

        .auto-style2 {
            width: 300px;
            position: absolute;
            height: 62px;
        }
    </style>


</asp:Content>
<asp:Content ID="Content8" ContentPlaceHolderID="CPH_BODY" runat="server">
    <form id="form1" runat="server">
        <asp:ScriptManager ID="ScriptManager1" runat="server">
            <Services>
                <asp:ServiceReference Path="~/webservices/wsTrayectoriaGeneracional.asmx" />
            </Services>
        </asp:ScriptManager>
        <div id="opciones" class="container-fluid text-center bg-grey" style="background: none;">
            <h2><strong>Trayectoria Generacional</strong></h2>
            <br />
            <div class="col-md-6">
                <div class="form-horizontal">
                    <div class="form-group">
                    </div>
                </div>
            </div>
        </div>

        <div class="container-fluid" style="display: flex; flex-wrap: wrap;">
            <div style="width: 60%; margin: 20px; align-content: center; align-items: center">
                <div class="form-horizontal">
                    <div style="display: flex; justify-content: center; width: 100%; margin-bottom: 10px;">
                        <b class="col-sm-4 control-label">Semestre:</b>
                        <div class="col-sm-8" id="divSemestre">
                            <select name="Semetres" style="width: 200px; height: 30px" id="cbSemestre"></select>
                        </div>
                    </div>
                    <div style="display: flex; justify-content: center; width: 100%; margin-bottom: 10px;">
                        <b class="col-sm-4 control-label">Año:</b>
                        <div class="col-sm-8" id="divAnio">
                            <select name="Año" style="width: 200px; height: 30px" id="cbAnio"></select>
                        </div>
                    </div>
                    <div style="display: flex; justify-content: center; width: 100%; margin-bottom: 10px;">
                        <b class="col-sm-4 control-label">Carrera:</b>
                        <div class="col-sm-8" id="divCarrera">
                            <select name="Semetres" style="width: 345px; height: 30px" id="cbCarrera"></select>
                        </div>
                    </div>
                    <div style="display: flex; justify-content: center; margin-top: 45px; width: 100%;">
                        <button onclick="Consultar()" type="button" class=" btn btn-primary btn-lg" id="btnConsultar">&#128270 Consultar</button>
                    </div>
                </div>
            </div>

            <div style="width: 30%; margin: 20px; justify-content: center">
                <div id="TablaFichas" style="width: 100%; display: flex; justify-content: center">
                    <table border="1" id="Fichas" style="margin: 0; width: 70%">
                        <tr>
                            <td style="width: 180px; word-wrap: break-word; text-align: center; font-weight: bolder; background-color: #E8EAEE;">Fichas: </td>
                            <td>
                                <input style="text-align: center; border: none" type="text" class="form-control" id="Aspirante1" oninput="acep()" disabled></td>
                        </tr>
                        <tr>
                            <td style="width: 180px; word-wrap: break-word; text-align: center; font-weight: bolder; background-color: #E8EAEE;">Propedeutico:</td>
                            <td>
                                <input style="text-align: center; border: none" type="text" class="form-control" id="Aspirante2" oninput="acep()" disabled></td>
                            <tr>
                                <td style="width: 180px; word-wrap: break-word; text-align: center; font-weight: bolder; background-color: #E8EAEE;">Aceptados:</td>
                                <td>
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control" id="Aspirante3" disabled></td>
                            </tr>
                        <tr>
                            <td style="width: 180px; word-wrap: break-word; text-align: center; font-weight: bolder; background-color: #E8EAEE;">Inscritos por fichas:</td>
                            <td>
                                <input style="text-align: center; border: none" type="text" class="form-control" id="Aspirante4" oninput="total()" disabled></td>
                        </tr>
                        <tr>
                            <td style="width: 180px; word-wrap: break-word; text-align: center; font-weight: bolder; background-color: #E8EAEE;">Inscritos por prope:</td>
                            <td>
                                <input style="text-align: center; border: none" type="text" class="form-control" id="Aspirante5" oninput="total()" disabled></td>
                        </tr>
                        <tr>
                            <td style="width: 180px; word-wrap: break-word; text-align: center; font-weight: bolder; background-color: #E8EAEE;">Total:</td>
                            <td>
                                <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control" id="Aspirante6" disabled></td>
                        </tr>
                    </table>
                </div>
                <p>&nbsp;</p>
                <div style="text-align: center">
                    <label>
                        Porcentaje de Absorción:
                        <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control" id="Aspirante7" />
                    </label>
                    <br />
                    <button onclick="Guardar()" type="button" class=" btn btn-primary btn-lg" id="btnGuardar" disabled>Guardar</button>
                    <button onclick="Editar()" type="button" class=" btn btn-primary btn-lg" id="btnEditar" disabled>Editar</button>
                </div>
            </div>

        </div>

        <div id="TablaSeguimiento">
            <h2 style="text-align: left"><strong>Seguimiento Generacional</strong></h2>
            <hr class="new1">

            <div id="segGeneracional">
                <table border="1" style="margin: 0 auto; text-align: center;" class="table table-bordered" id="tblSeguimiento">
                    <tr style="background-color: #e7e7e7;">
                        <th class="thSemestre">Semestre </th>
                        <td class="sem" style="padding-left: 300px!important">
                            <p style="text-align: center; border: none" id="Sem1">
                        </td>
                        <td class="sem">
                            <p style="text-align: center; border: none" id="Sem2">
                        </td>
                        <td class="sem">
                            <p style="text-align: center; border: none" id="Sem3">
                        </td>
                        <td class="sem">
                            <p style="text-align: center; border: none" id="Sem4">
                        </td>
                        <td class="sem">
                            <p style="text-align: center; border: none" id="Sem5">
                        </td>
                        <td class="sem">
                            <p style="text-align: center; border: none" id="Sem6">
                        </td>
                        <td class="sem">
                            <p style="text-align: center; border: none" id="Sem7">
                        </td>
                        <td class="sem">
                            <p style="text-align: center; border: none" id="Sem8">
                        </td>
                        <td class="sem">
                            <p style="text-align: center; border: none" id="Sem9">
                        </td>
                        <td class="sem">
                            <p style="text-align: center; border: none" id="Sem10">
                        </td>
                        <td class="sem">
                            <p style="text-align: center; border: none" id="Sem11">
                        </td>
                        <td class="sem">
                            <p style="text-align: center; border: none" id="Sem12">
                        </td>
                        <td class="sem">
                            <p style="text-align: center; border: none" id="Sem13">
                        </td>

                    </tr>
                    <tbody>
                        <tr>
                            <td class="titulo" style="background-color: #e7e7e7; position: absolute; width: 300px; height: 50px;">
                                <div style="background-color: #e7e7e7;">Ingresos / Reinscripciones</div>
                            </td>
                            <td style="padding-left: 300px !important; text-align: center" class="col-lg-2">
                                <div class="form-control" style="background-color: #e7e7e7;">
                                    <p style="text-align: center" id="Esem1"></p>
                                </div>
                                <td style="text-align: center" class="col-lg-2">
                                    <div class="form-control" style="background-color: #e7e7e7;">
                                        <p style="text-align: center" id="Esem2"></p>
                                    </div>
                                </td>
                            <td style="text-align: center" class="col-lg-2">
                                <div class="form-control" style="background-color: #e7e7e7;">
                                    <p style="text-align: center" id="Esem3"></p>
                                </div>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <div class="form-control" style="background-color: #e7e7e7;">
                                    <p style="text-align: center" id="Esem4"></p>
                                </div>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <div class="form-control" style="background-color: #e7e7e7;">
                                    <p style="text-align: center" id="Esem5"></p>
                                </div>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <div class="form-control" style="background-color: #e7e7e7;">
                                    <p style="text-align: center" id="Esem6"></p>
                                </div>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <div class="form-control" style="background-color: #e7e7e7;">
                                    <p style="text-align: center" id="Esem7"></p>
                                </div>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <div class="form-control" style="background-color: #e7e7e7;">
                                    <p style="text-align: center" id="Esem8"></p>
                                </div>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <div class="form-control" style="background-color: #e7e7e7;">
                                    <p style="text-align: center" id="Esem9"></p>
                                </div>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <div class="form-control" style="background-color: #e7e7e7;">
                                    <p style="text-align: center" id="Esem10"></p>
                                </div>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <div class="form-control" style="background-color: #e7e7e7;">
                                    <p style="text-align: center" id="Esem11"></p>
                                </div>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <div class="form-control" style="background-color: #e7e7e7;">
                                    <p style="text-align: center" id="Esem12"></p>
                                </div>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <div class="form-control" style="background-color: #e7e7e7;">
                                    <p style="text-align: center" id="Esem13"></p>
                                </div>
                            </td>
                        </tr>
                        <tr>
                            <td style="width: 300px; word-wrap: break-word; text-align: center; background-color: #e7e7e7; position: absolute; height: 50px;">Bajas temporales</td>
                            <td style="padding-left: 300px !important; text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Btemp1"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Btemp1Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Btemp2"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Btemp2Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Btemp3"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Btemp3Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Btemp4"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Btemp4Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Btemp5"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Btemp5Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Btemp6"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Btemp6Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Btemp7"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Btemp7Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Btemp8"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Btemp8Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Btemp9"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Btemp9Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Btemp10"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Btemp10Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Btemp11"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Btemp11Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Btemp12"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Btemp12Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Btemp13"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Btemp13Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                        </tr>
                        <tr>
                            <td style="width: 300px; word-wrap: break-word; text-align: center; background-color: #e7e7e7; position: absolute; height: 50px;">Bajas definitivas</td>
                            <td style="padding-left: 300px !important; text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Bdef1"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Bdef1Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Bdef2"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Bdef2Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Bdef3"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Bdef3Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Bdef4"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Bdef4Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Bdef5"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Bdef5Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Bdef6"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Bdef6Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Bdef7"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Bdef7Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Bdef8"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Bdef8Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Bdef9"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Bdef9Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Bdef10"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Bdef10Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Bdef11"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Bdef11Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Bdef12"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Bdef12Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Bdef13"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Bdef13Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                        </tr>
                        <tr>
                            <td style="width: 300px; word-wrap: break-word; text-align: center; background-color: #e7e7e7; position: absolute; height: 50px;">Aprobación</td>
                            <td style="padding-left: 300px !important; text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Apro1"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Apro1Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Apro2"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Apro2Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Apro3"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Apro3Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Apro4"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Apro4Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Apro5"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Apro5Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Apro6"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Apro6Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Apro7"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Apro7Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Apro8"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Apro8Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Apro9"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Apro9Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Apro10"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Apro10Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Apro11"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Apro11Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Apro12"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Apro12Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Apro13"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Apro13Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>

                        </tr>
                        <tr>
                            <td style="width: 300px; word-wrap: break-word; text-align: center; background-color: #e7e7e7; position: absolute; height: 50px;">Reprobación</td>
                            <td style="padding-left: 300px !important; text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Repro1"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Repro1Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Repro2"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Repro2Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Repro3"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Repro3Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Repro4"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Repro4Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Repro5"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Repro5Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Repro6"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Repro6Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Repro7"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Repro7Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Repro8"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Repro8Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Repro9"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Repro9Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Repro10"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Repro10Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Repro11"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Repro11Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Repro12"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Repro12Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Repro13"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="Repro13Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                        </tr>
                        <tr>
                            <td class="titulo" style="background-color: #e7e7e7; position: absolute; width: 300px; height: 50px;">
                                <div style="background-color: #e7e7e7;">Total de materias inscritas</div>
                            </td>
                            <td style="padding-left: 300px !important; text-align: center" class="col-lg-2">
                                <div class="form-control" style="background-color: #e7e7e7;">
                                    <p style="text-align: center" id="TMI1"></p>
                                </div>
                                <td style="text-align: center" class="col-lg-2">
                                    <div class="form-control" style="background-color: #e7e7e7;">
                                        <p style="text-align: center" id="TMI2"></p>
                                    </div>
                                </td>
                            <td style="text-align: center" class="col-lg-2">
                                <div class="form-control" style="background-color: #e7e7e7;">
                                    <p style="text-align: center" id="TMI3"></p>
                                </div>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <div class="form-control" style="background-color: #e7e7e7;">
                                    <p style="text-align: center" id="TMI4"></p>
                                </div>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <div class="form-control" style="background-color: #e7e7e7;">
                                    <p style="text-align: center" id="TMI5"></p>
                                </div>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <div class="form-control" style="background-color: #e7e7e7;">
                                    <p style="text-align: center" id="TMI6"></p>
                                </div>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <div class="form-control" style="background-color: #e7e7e7;">
                                    <p style="text-align: center" id="TMI7"></p>
                                </div>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <div class="form-control" style="background-color: #e7e7e7;">
                                    <p style="text-align: center" id="TMI8"></p>
                                </div>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <div class="form-control" style="background-color: #e7e7e7;">
                                    <p style="text-align: center" id="TMI9"></p>
                                </div>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <div class="form-control" style="background-color: #e7e7e7;">
                                    <p style="text-align: center" id="TMI10"></p>
                                </div>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <div class="form-control" style="background-color: #e7e7e7;">
                                    <p style="text-align: center" id="TMI11"></p>
                                </div>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <div class="form-control" style="background-color: #e7e7e7;">
                                    <p style="text-align: center" id="TMI12"></p>
                                </div>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <div class="form-control" style="background-color: #e7e7e7;">
                                    <p style="text-align: center" id="TMI13"></p>
                                </div>
                            </td>
                        </tr>
                        <tr>
                            <td style="width: 300px; word-wrap: break-word; text-align: center; background-color: #e7e7e7; position: absolute; height: 50px;">Total de materias aprobadas</td>
                            <td style="padding-left: 300px !important; text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="CFA1"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="CFA1Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="CFA2"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="CFA2Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="CFA3"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="CFA3Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="CFA4"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="CFA4Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="CFA5"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="CFA5Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="CFA6"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="CFA6Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="CFA7"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="CFA7Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="CFA8"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="CFA8Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="CFA9"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="CFA9Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="CFA10"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="CFA10Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="CFA11"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="CFA11Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="CFA12"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="CFA12Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="CFA13"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="CFA13Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                        </tr>
                        <tr>
                            <td style="width: 300px; word-wrap: break-word; text-align: center; background-color: #e7e7e7; position: absolute; height: 50px;">Total de materias reprobadas</td>
                            <td style="padding-left: 300px !important; text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="CFR1"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="CFR1Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="CFR2"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="CFR2Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="CFR3"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="CFR3Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="CFR4"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="CFR4Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="CFR5"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="CFR5Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="CFR6"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="CFR6Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="CFR7"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="CFR7Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="CFR8"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="CFR8Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="CFR9"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="CFR9Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="CFR10"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="CFR10Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="CFR11"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="CFR11Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="CFR12"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="CFR12Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                            <td style="text-align: center" class="col-lg-2">
                                <table>
                                    <tr class="row">
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="CFR13"></p>
                                            </div>
                                        </td>
                                        <td class="col-lg-1" style="text-align: center">
                                            <div class="form-control doble" style="background-color: #e7e7e7;">
                                                <p style="text-align: center" id="CFR13Prom"></p>
                                            </div>
                                        </td>
                                    </tr>
                                </table>
                            </td>
                        </tr>
                    </tbody>
                </table>
            </div>
        </div>
        <p>&nbsp;</p>
        <div style="text-align: center" class="row">
            <div class="col-lg-4"></div>
            <div class="col-lg-2" style="text-align: right">
                <label>Alumnos egresados:</label>
            </div>
            <div class="col-lg-1">
                <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control" id="TotalEG"></div>
            <div class="col-lg-1">
                <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control" id="TotalEGP"></div>
        </div>
        <div style="text-align: right">
            <button onclick="tableToExcel('segGeneracional','Trayectoria Académica')" type="button" class=" btn btn-primary btn-lg" id="btnExportar" disabled>Exportar a Excel</button>
        </div>

        <div style="text-align: center;" class="table-responsive">
            <table border="1" style="margin: 0 auto;" class="table table-bordered" id="table2"></table>
        </div>

        <p>&nbsp;</p>
        <p></p>
        <div id="TablaEstudiantes">
            <h2 style="text-align: left"><strong>Estudiantes</strong></h2>
            <hr class="new1">
            <div style="text-align: center; width: 100%; align-content: center center" class="table-responsive">
                <table border="1" style="margin: auto; width: 60%" class="table table-bordered" id="tableStudents"></table>
            </div>
        </div>

        <div class="container-fluid">
            <h2 style="text-align: left"><strong>Materias Reprobadas</strong></h2>
            <hr class="new1">
            <div class="col-xs-6" id="MateriasReprobadas">
                <div style="text-align: center; width: 100%; align-content: center center" class="table-responsive">
                    <table border="1" style="margin: auto; width: 60%" class="table table-bordered" id="tblMaterias"></table>
                </div>
            </div>
            <div class="col-xs-6">
                <div id="graficaMat">
                    <canvas id="myChart3"></canvas>
                </div>
            </div>
        </div>

        <p>&nbsp;</p>


        <div class="modal" id="modal1">
            <div class="modal-dialog">
                <section class="modal-content">
                    <img src="../../imgs/EngraneDoradoCompleto.png" class="amarillo" id="amarillo" width="300px" />
                    <img src="../../imgs/EngraneVerdeCompleto.png" class="engraverde" id="engraverde" width="300px" />
                    <img src="../../imgs/Letras.png" class="letras" id="letras" width="300px" />
                    <img src="../../imgs/FondoDoradoBorde.png" class="borde" id="borde" width="300px" />
                    <p class="mensaje">Espere un momento...</p>
                </section>
            </div>
        </div>

        <link href="<%= ResolveClientUrl("~/Content/dataTables.bootstrap.min.css") %>" rel="stylesheet" type="text/css" />
        <script src="<%= ResolveClientUrl("~/Scripts/jquery.dataTables.min.js") %>" type="text/javascript"></script>
        <script src="<%= ResolveClientUrl("~/Scripts/dataTables.bootstrap.min.js") %>" type="text/javascript"></script>
        <script src="https://cdn.jsdelivr.net/npm/chart.js@3.7.1/dist/chart.min.js"></script>
        <script src="trayectoriaGeneracional.js"></script>
        <script src="../../Scripts/dialogosjQuery.js"></script>
        <script src="../../../Scripts/bootstrapValidator.min.js"></script>
    </form>

</asp:Content>
