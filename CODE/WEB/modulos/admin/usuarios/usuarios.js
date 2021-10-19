

var config = "../../../config.js";
$.getScript(config, function () {
    //console.log("Script global loaded but not necessarily executed.");
    //console.log('So we can use constants like SITE_URL: ' + CONFIG.get('SITE_URL'));

    var ws_folder = '/webservices';
    var ws_usuarios = '/wsUsuarios.asmx'; //specify your service name

    $(document).ready(function () {
        $.ajax({
            type: "POST",
            url: CONFIG.get('SITE_URL') + ws_folder + ws_usuarios + "/getTodos", //specify your operation.
            contentType: "application/json; charset=utf-8",
            dataType: "json",
            success: OnSuccessCall,
            error: OnErrorCall
        });
    });

    function OnSuccessCall(response) {
        //console.log("ITSUR-ADMISION:", response.d);

        var dataSet = JSON.parse(response.d);

        if (dataSet) { //Si hay datos entonces...
            $('#example').dataTable({
                data: dataSet,
                columns: [
                    { title: "Id", data: "Id", render: $.fn.dataTable.render.number() }, //use of render can help mitigate XSS attacks (https://datatables.net/manual/security)
                    { title: "Nombre", data: "Nombre", render: $.fn.dataTable.render.text() },
                    { title: "Contraseña", data: "Password", render: $.fn.dataTable.render.text() },
                    { title: "Email", data: "Email", render: $.fn.dataTable.render.text() },
                    {
                        title: "Fecha Nacimiento",
                        data: "FechaNacimiento",
                        render: function (data, type, row) { //use of render can help to give an specific data format (https://datatables.net/manual/data/renderers)
                            var birthday = new Date(parseInt(row.FechaNacimiento.replace('/Date(', '')));
                            return birthday.toUTCString();
                        }
                    },
                    { title: "Rol", data: "Rol", render: $.fn.dataTable.render.text() },
                    {
                        title: "Edad",
                        data: null,
                        render: function (data, type, row) {  //use of render can help to give calculate new data (https://datatables.net/manual/data/renderers)
                            var birthday = new Date(parseInt(data.FechaNacimiento.replace('/Date(', '')));
                            return ~~((Date.now() - birthday) / (31557600000));
                        }
                    }
                ],
                "language": {
                    "url": "../../../Content/jquery.dataTables_i18n.spanish.json"
                }
            });
        } 
    }
    function OnErrorCall(response) {
        $("#content").text(response.status + " " + response.statusText);
    }

});