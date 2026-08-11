#!/bin/bash
# Este script crea el workspace y el store PostGIS via REST API al arrancar
# Lo ejecuta Clever Cloud una vez GeoServer esta UP

set -e
GEOSERVER_URL="http://localhost:8080/geoserver"
ADMIN=${GEOSERVER_ADMIN_USER:-admin}
PASS=${GEOSERVER_ADMIN_PASSWORD:-admin123!!CambiaEsto}

echo "Esperando GeoServer..."
until curl -s -u $ADMIN:$PASS $GEOSERVER_URL/rest/about/status | grep -q RUNNING; do sleep 5; done

echo "Creando workspace habitats..."
curl -s -u $ADMIN:$PASS -XPOST -H "Content-type: text/xml" -d "<workspace><name>habitats</name></workspace>" $GEOSERVER_URL/rest/workspaces || true

echo "Creando datastore postgis (raster + vector)..."
cat > /tmp/datastore.xml <<EOF
<dataStore>
  <name>clever_postgis</name>
  <type>PostGIS</type>
  <enabled>true</enabled>
  <workspace><name>habitats</name></workspace>
  <connectionParameters>
    <entry key="host">${POSTGIS_HOST}</entry>
    <entry key="port">${POSTGIS_PORT:-5432}</entry>
    <entry key="database">${POSTGIS_DB}</entry>
    <entry key="user">${POSTGIS_USER}</entry>
    <entry key="passwd">${POSTGIS_PASS}</entry>
    <entry key="dbtype">postgis</entry>
    <entry key="schema">public</entry>
    <entry key="Loose bbox">true</entry>
    <entry key="Estimated extends">true</entry>
    <entry key="validate connections">true</entry>
    <entry key="max connections">5</entry>
    <entry key="min connections">1</entry>
  </connectionParameters>
</dataStore>
EOF

curl -s -u $ADMIN:$PASS -XPOST -H "Content-type: text/xml" -d @/tmp/datastore.xml $GEOSERVER_URL/rest/workspaces/habitats/datastores || true

echo "Listo. Ahora publica las capas desde UI o REST"

