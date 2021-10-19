var CONFIG = (function () {
    var private = {
        //Global settings
        'SITE_URL': 'http://localhost:52750',

        //Another const
        'ANOTHER_CONST': '2'
    };

    return {
        get: function (name) { return private[name]; }
    };
})();