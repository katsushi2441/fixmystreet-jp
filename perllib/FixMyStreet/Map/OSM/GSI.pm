# FixMyStreet:Map::OSM::GSI
# 国土地理院 淡色地図 (Geospatial Information Authority of Japan, pale map).
#
# tile.openstreetmap.org の利用規約は大量アクセスを想定していないため、
# 日本語版の既定の地図はこちらにする。出典表示が条件で、申請は不要。
# https://maps.gsi.go.jp/development/ichiran.html

package FixMyStreet::Map::OSM::GSI;
use Moo;
extends 'FixMyStreet::Map::OSM';

has '+map_type' => ( default => 'OpenLayers.Layer.OSM.GSIPale' );

# 淡色地図はズーム18まで。min_zoom_level 13 から 6 段で 13..18
has '+zoom_levels' => ( default => 6 );

has '+base_tile_url' => ( default => 'cyberjapandata.gsi.go.jp/xyz/pale' );

has '+copyright' => ( default =>
    '<a href="https://maps.gsi.go.jp/development/ichiran.html">国土地理院</a>'
);

sub map_javascript { [
    '/vendor/OpenLayers/OpenLayers.wfs.js',
    '/js/map-OpenLayers.js',
    '/js/map-OpenStreetMap.js',
    '/js/map-gsi.js',
] }

1;
