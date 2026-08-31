# run this from home directory for access to .vscode
CRS=XXXXXX
HOST=192.168.XX.227
DB=XXXXXXXXXXXX

XMIN=XXXXXXXXX
YMIN=XXXXXXXXX
XMAX=XXXXXXXXX
YMAX=XXXXXXXXX

sudo mount -a
sudo ip link set dev eth0 mtu 1392

# if the database doesn't already exists then create it from the template to avoid having to click around in dbeaver. 
# mkdir -p .vscode/
# psql -h $HOST -U postgres -tc "SELECT 1 FROM pg_database WHERE datname = '$DB'" | grep -q 1 || \
# psql -h $HOST -U postgres -c "CREATE DATABASE $DB template template1 owner gis" \

# add database connection to vscode if that doesnt' exist
# touch .vscode/settings.json
# connstring=",\"sqltools.connections\": [{\"previewLimit\":50,\"server\":\"$HOST\",\"port\":5432,\"driver\":\"PostgreSQL\",\"name\":\"$DB\",\"database\":\"$DB\",\"username\":\"gis\",\"password\":\"gis\"}]"
# [ -s .vscode/settings.json ] && echo "file has something" && grep -q "sqltools.connections" ./.vscode/settings.json || sed -i "\$i ${connstring}" .vscode/settings.json || echo "file is empty" && grep -q "sqltools.connections" ./.vscode/settings.json || echo -e "{\"sqltools.connections\": [{\"previewLimit\": 50,\"server\": \"$HOST\",\"port\": 5432,\"driver\": \"PostgreSQL\",\"name\": \"$DB\",\"database\": \"$DB\",\"username\": \"gis\",\"password\": \"gis\"}]}"  >> ./.vscode/settings.json

# clear files if there is old info still written to them
truncate -s 0 uploads/progress.log
truncate -s 0 uploads/errors.log

SOURCE_FILE="XXXXXXXXXXXXXXXXXXXXXXXXXXX"
TABLE=XXXXXXXXXXXXXXXXXXXXXX
echo $TABLE
echo $TABLE >> uploads/progress.log
echo $TABLE >> uploads/errors.log
ogr2ogr -lco GEOMETRY_NAME=geom -f "PostgreSQL" PG:"host=$HOST dbname=$DB user=gis password=gis" \
"/mnt/$SOURCE_FILE" -nln received.$TABLE -clipdst $XMIN $YMIN $XMAX $YMAX \
-overwrite -progress --config PG_USE_COPY YES -t_srs EPSG:$CRS -nlt PROMOTE_TO_MULTI -lco PRECISION=NO >>uploads/progress.log 2>>uploads/errors.log

