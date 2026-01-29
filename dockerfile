# Use official SonarQube LTS base image
FROM sonarqube:10-community

# Maintainer info
LABEL maintainer="you@example.com"

# Optional: Add custom plugins
# COPY plugins/*.jar /opt/sonarqube/extensions/plugins/

# Optional: Increase Elasticsearch memory if needed
ENV SONAR_ES_JAVA_OPTS="-Xms512m -Xmx512m"

# Expose SonarQube's default ports
EXPOSE 9000

# Healthcheck to ensure SonarQube is running
HEALTHCHECK --interval=30s --timeout=10s --start-period=30s \
  CMD curl -f http://localhost:9000/api/system/health || exit 1

# Start SonarQube
ENTRYPOINT ["/opt/sonarqube/bin/run.sh"]
