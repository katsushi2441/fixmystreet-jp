/**
 * Class: OpenLayers.Layer.OSM.GSIPale
 * 国土地理院 淡色地図。FixMyStreet::Map::OSM::GSI から使う。
 */
OpenLayers.Layer.OSM.GSIPale = OpenLayers.Class(OpenLayers.Layer.OSM, {
    initialize: function(name, options) {
        var url = "https://cyberjapandata.gsi.go.jp/xyz/pale/${z}/${x}/${y}.png";
        options = OpenLayers.Util.extend({
            maxResolution: 156543.03390625/Math.pow(2, options.zoomOffset || 0),
            numZoomLevels: 19,
            buffer: 0,
            attribution: '<div class="os-api-branding copyright"><a href="https://maps.gsi.go.jp/development/ichiran.html" target="_blank" rel="noopener">国土地理院</a></div>'
        }, options);
        var newArguments = [name, url, options];
        OpenLayers.Layer.OSM.prototype.initialize.apply(this, newArguments);
    },

    CLASS_NAME: "OpenLayers.Layer.OSM.GSIPale"
});
