truncate -s 0 uploads/progress.log
truncate -s 0 uploads/errors.log

CRS=2913
XMIN=7485521.332792532
YMIN=425039.5309150435
XMAX=7529585.702413041
YMAX=468127.0182320105

declare -A files_list
files_list=()

files_list["gis_osm_pofw_a_free_1.shp"]="place_of_worship_footprints"
files_list["gis_osm_pofw_free_1.shp"]="place_of_worship_points"
files_list["gis_osm_pois_a_free_1.shp"]="poi_footprints"
files_list["gis_osm_pois_free_1.shp"]="pois"
files_list["gis_osm_railways_free_1.shp"]="rail"
files_list["gis_osm_roads_free_1.shp"]="roads"
files_list["gis_osm_traffic_a_free_1.shp"]="traffic_areas"
files_list["gis_osm_traffic_free_1.shp"]="traffic"
files_list["gis_osm_transport_a_free_1.shp"]="transport_areas"
files_list["gis_osm_transport_free_1.shp"]="transport"
files_list["gis_osm_water_a_free_1.shp"]="water_areas"
files_list["gis_osm_waterways_free_1.shp"]="waterways"
files_list["gis_osm_buildings_a_free_1.shp"]="buildings"
files_list["gis_osm_natural_a_free_1.shp"]="natural_area"
files_list["gis_osm_natural_free_1.shp"]="natural_points"
files_list["gis_osm_places_a_free_1.shp"]="places_areas"
files_list["gis_osm_landuse_a_free_1.shp"]="landuse"
files_list["gis_osm_places_free_1.shp"]="place_points"

inpath="/mnt/k/Oregon/_Statewide/20220721_osm/oregon-latest-free/"
outpath="/mnt/h/E0000/00POR.00130.00_Independence Parking Code Assistance/PRODUCTION/GIS/GENERATED/osm.gpkg"

for key in "${!files_list[@]}"; \
do 
# echo "$key" 
# echo ${files_list[$key]}; 
source=$inpath$key
echo $source
# echo "${files_list[$key]}" >> uploads/progress.log 
# echo "${files_list[$key]}" >> uploads/errors.log 
ogr2ogr -f "GPKG" "$outpath" "${inpath}${key}" -clipdst $XMIN $YMIN $XMAX $YMAX -t_srs EPSG:$CRS -overwrite -progress -nlt PROMOTE_TO_MULTI >>uploads/progress.log 2>>uploads/errors.log 
done
