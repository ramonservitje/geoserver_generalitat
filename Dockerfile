FROM kartoza/geoserver:2.25.2

# --- Ligero ---
ENV JAVA_OPTS="-Xms256m -Xmx768m -XX:+UseG1GC -DGEOSERVER_CSRF_DISABLED=true -Dorg.geoserver.cors.enabled=true -Dorg.geoserver.cors.allowed.origins=* -Dorg.geoserver.cors.allowed.methods=GET,POST,PUT,DELETE,OPTIONS -Dorg.geoserver.cors.allowed.headers=*"
ENV GEOSERVER_ADMIN_USER=admin
ENV GEOSERVER_ADMIN_PASSWORD=admin123!!CambiaEsto
ENV INITIAL_MEMORY=256M
ENV MAXIMUM_MEMORY=768M
ENV GEOSERVER_DATA_DIR=/opt/geoserver/data_dir
ENV ENABLE_JSONP=true
ENV CORS_ENABLED=true
ENV CORS_ALLOWED_ORIGINS=*
ENV CORS_ALLOWED_METHODS=GET,POST,PUT,DELETE,OPTIONS
ENV CORS_ALLOWED_HEADERS=*

# Quita datos de ejemplo para aligerar 200MB
RUN rm -rf /opt/geoserver/data_dir/data/sf /opt/geoserver/data_dir/data/tiger /opt/geoserver/data_dir/data/nurc 2>/dev/null || true

# Script de auto-configuración
COPY setup_geoserver.sh /tmp/setup_geoserver.sh
RUN chmod +x /tmp/setup_geoserver.sh

EXPOSE 8080