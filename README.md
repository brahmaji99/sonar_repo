#Run the container using below command

docker build -t my-sonarqube .
docker run -d --name sonarqube \
  -p 9000:9000 \
  -e SONAR_ES_BOOTSTRAP_CHECKS_DISABLE=true \
  my-sonarqube
