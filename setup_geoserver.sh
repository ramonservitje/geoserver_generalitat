#!/bin/bash
# Este script se ejecuta al arrancar el contenedor en Clever
# Copia los SLD a data_dir si no existen
mkdir -p /opt/geoserver/data_dir/styles
cp /tmp/styles/*.sld /opt/geoserver/data_dir/styles/ 2>/dev/null || true
echo "Styles copied"
