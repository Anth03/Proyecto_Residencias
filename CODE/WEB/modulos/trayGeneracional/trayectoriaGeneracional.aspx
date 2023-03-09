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
                    <label>Absorción:
                        <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control" id="Aspirante7" />
                    </label><br />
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
                            <td style="padding-left: 300px !important;">
                                <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control" id="Esem1"></td>
                            <td>
                                <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control" id="Esem2"></td>
                            <td>
                                <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control" id="Esem3"></td>
                            <td>
                                <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control" id="Esem4"></td>
                            <td>
                                <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control" id="Esem5"></td>
                            <td>
                                <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control" id="Esem6"></td>
                            <td>
                                <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control" id="Esem7"></td>
                            <td>
                                <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control" id="Esem8"></td>
                            <td>
                                <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control" id="Esem9"></td>
                            <td>
                                <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control" id="Esem10"></td>
                            <td>
                                <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control" id="Esem11"></td>
                            <td>
                                <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control" id="Esem12"></td>
                            <td>
                                <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control" id="Esem13"></td>
                        </tr>
                        <tr>
                            <td style="width: 300px; word-wrap: break-word; text-align: center; background-color: #e7e7e7; position: absolute; height: 50px;">Bajas temporales</td>
                            <td style="padding-left: 300px !important;">
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Btemp1">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Btemp1Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Btemp2">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Btemp2Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Btemp3">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Btemp3Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Btemp4">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Btemp4Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Btemp5">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Btemp5Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Btemp6">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Btemp6Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Btemp7">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Btemp7Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Btemp8">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Btemp8Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Btemp9">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Btemp9Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Btemp10">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Btemp10Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Btemp11">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Btemp11Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Btemp12">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Btemp12Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Btemp13">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Btemp13Prom">
                                </div>
                            </td>
                        </tr>
                        <tr>
                            <td style="width: 300px; word-wrap: break-word; text-align: center; background-color: #e7e7e7; position: absolute; height: 50px;">Bajas definitivas</td>
                            <td style="padding-left: 300px !important;">
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Bdef1">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Bdef1Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Bdef2">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Bdef2Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Bdef3">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Bdef3Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Bdef4">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Bdef4Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Bdef5">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Bdef5Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Bdef6">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Bdef6Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Bdef7">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Bdef7Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Bdef8">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Bdef8Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Bdef9">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Bdef9Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Bdef10">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Bdef10Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Bdef11">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Bdef11Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Bdef12">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Bdef12Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Bdef13">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Bdef13Prom">
                                </div>
                            </td>
                        </tr>
                        <tr>
                            <td style="width: 300px; word-wrap: break-word; text-align: center; background-color: #e7e7e7; position: absolute; height: 50px;">Aprobación</td>
                            <td style="padding-left: 300px !important;">
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Apro1">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Apro1Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Apro2">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Apro2Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Apro3">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Apro3Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Apro4">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Apro4Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Apro5">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Apro5Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Apro6">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Apro6Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Apro7">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Apro7Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Apro8">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Apro8Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Apro9">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Apro9Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Apro10">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Apro10Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Apro11">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Apro11Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Apro12">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Apro12Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Apro13">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Apro13Prom">
                                </div>
                            </td>
                        </tr>
                        <tr>
                            <td style="width: 300px; word-wrap: break-word; text-align: center; background-color: #e7e7e7; position: absolute; height: 50px;">Reprobación</td>
                            <td style="padding-left: 300px !important;">
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Repro1">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Repro1Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Repro2">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Repro2Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Repro3">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Repro3Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Repro4">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Repro4Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Repro5">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Repro5Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Repro6">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Repro6Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Repro7">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Repro7Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Repro8">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Repro8Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Repro9">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Repro9Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Repro10">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Repro10Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Repro11">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Repro11Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Repro12">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Repro12Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Repro13">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="Repro13Prom">
                                </div>
                            </td>
                        </tr>
                        <tr>
                            <td class="titulo" style="background-color: #e7e7e7; position: absolute; width: 300px; height: 50px;">
                                <div style="background-color: #e7e7e7;">Total de materias inscritas</div>
                            </td>
                            <td style="padding-left: 300px !important;">
                                <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control" id="TMI1"></td>
                            <td>
                                <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control" id="TMI2"></td>
                            <td>
                                <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control" id="TMI3"></td>
                            <td>
                                <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control" id="TMI4"></td>
                            <td>
                                <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control" id="TMI5"></td>
                            <td>
                                <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control" id="TMI6"></td>
                            <td>
                                <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control" id="TMI7"></td>
                            <td>
                                <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control" id="TMI8"></td>
                            <td>
                                <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control" id="TMI9"></td>
                            <td>
                                <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control" id="TMI10"></td>
                            <td>
                                <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control" id="TMI11"></td>
                            <td>
                                <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control" id="TMI12"></td>
                            <td>
                                <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control" id="TMI13"></td>
                        </tr>
                        <tr>
                            <td style="width: 300px; word-wrap: break-word; text-align: center; background-color: #e7e7e7; position: absolute; height: 50px;">Total de materias aprobadas</td>
                            <td style="padding-left: 300px !important;">
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="CFA1">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="CFA1Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="CFA2">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="CFA2Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="CFA3">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="CFA3Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="CFA4">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="CFA4Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="CFA5">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="CFA5Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="CFA6">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="CFA6Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="CFA7">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="CFA7Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="CFA8">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="CFA8Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="CFA9">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="CFA9Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="CFA10">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="CFA10Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="CFA11">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="CFA11Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="CFA12">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="CFA12Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="CFA13">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="CFA13Prom">
                                </div>
                            </td>
                        </tr>
                        <tr>
                            <td style="width: 300px; word-wrap: break-word; text-align: center; background-color: #e7e7e7; position: absolute; height: 50px;">Total de materias reprobadas</td>
                            <td style="padding-left: 300px !important">
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="CFR1">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="CFR1Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="CFR2">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="CFR2Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="CFR3">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="CFR3Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="CFR4">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="CFR4Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="CFR5">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="CFR5Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="CFR6">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="CFR6Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="CFR7">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="CFR7Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="CFR8">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="CFR8Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="CFR9">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="CFR9Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="CFR10">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="CFR10Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="CFR11">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="CFR11Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="CFR12">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="CFR12Prom">
                                </div>
                            </td>
                            <td>
                                <div class="celda">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="CFR13">
                                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control doble" id="CFR13Prom">
                                </div>
                            </td>
                        </tr>
                    </tbody>

                </table>
            </div>

            <div style="text-align: center">
                <label>
                    Alumnos egresados: 
                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control" id="TotalEG">
                    <input readonly="readonly" style="text-align: center; border: none" type="text" class="form-control" id="TotalEGP">
                </label>
            </div>
            <div style = "text-align: right">
                    <button onclick="Expotar()" type="button" class=" btn btn-primary btn-lg" id="btnExportar" disabled>Exportar a Excel</button>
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

            <div id="MateriasReprobadas">
                <h2 style="text-align: left"><strong>Materias Reprobadas</strong></h2>
                <hr class="new1">
                <div style="text-align: center; width: 100%; align-content: center center" class="table-responsive">
                    <table border="1" style="margin: auto; width: 60%" class="table table-bordered" id="tblMaterias"></table>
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
        <script src="trayectoriaGeneracional.js"></script>
        <script src="../../Scripts/dialogosjQuery.js"></script>
        <script src="../../../Scripts/bootstrapValidator.min.js"></script>
    </form>

</asp:Content>
