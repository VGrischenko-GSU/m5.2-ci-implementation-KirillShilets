#!/bin/sh
set -eu
set +x
export JAVA_HOME=/opt/jdk17
export PATH="$JAVA_HOME/bin:/var/jenkins_home/tools/hudson.tasks.Maven_MavenInstallation/Maven/bin:$PATH"
export JAVA_TOOL_OPTIONS='-Xmx768m --add-opens=java.prefs/java.util.prefs=ALL-UNNAMED'
cd mock-project/backend-springboot
chmod +x gradlew
./gradlew --no-daemon clean test bootJar
/var/jenkins_home/tools/hudson.plugins.sonar.SonarRunnerInstallation/SonarScanner/bin/sonar-scanner \
  -Dsonar.host.url=http://ci-sonarqube:9000 -Dsonar.projectKey=mock-ecommerce-backend \
  -Dsonar.sources=src/main/java -Dsonar.tests=src/test/java -Dsonar.java.binaries=build/classes/java/main \
  -Dsonar.junit.reportPaths=build/test-results/test -Dsonar.coverage.jacoco.xmlReportPaths=build/reports/jacoco/test/jacocoTestReport.xml -Dsonar.qualitygate.wait=true -Dsonar.token="$SONAR_TOKEN"
jar_file=$(find build/libs -maxdepth 1 -name '*.jar' ! -name '*-plain.jar' | head -n 1)
test -n "$jar_file"
settings=$(mktemp)
trap 'rm -f "$settings"' EXIT
printf '<settings><servers><server><id>nexus-snapshots</id><username>%s</username><password>%s</password></server></servers></settings>' "$NEXUS_USER" "$NEXUS_PASSWORD" > "$settings"
mvn -B -s "$settings" deploy:deploy-file -DrepositoryId=nexus-snapshots -Durl=http://ci-nexus:8081/repository/maven-snapshots/ -Dfile="$jar_file" -DgroupId=io.spring.realworld -DartifactId=backend-freestyle -Dversion="1.0.${BUILD_NUMBER}-SNAPSHOT" -Dpackaging=jar -DgeneratePom=true
