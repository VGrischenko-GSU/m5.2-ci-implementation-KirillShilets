#!/bin/sh
set -eu
set +x
export JAVA_HOME=/opt/jdk17
export PATH="/var/jenkins_home/tools/jenkins.plugins.nodejs.tools.NodeJSInstallation/NodeJS/bin:$JAVA_HOME/bin:$PATH"
export CI=true NODE_OPTIONS=--openssl-legacy-provider
cd mock-project/frontend-react
rm -f frontend-freestyle-*.zip
npm ci --no-audit --no-fund --legacy-peer-deps
npm run build
npm test -- --watch=false --runInBand --coverage --json --outputFile=jest-results.json
node "$WORKSPACE/hw-5.2-ci-implementation/scripts/jest-json-to-junit.js" jest-results.json jest-junit.xml
/var/jenkins_home/tools/hudson.plugins.sonar.SonarRunnerInstallation/SonarScanner/bin/sonar-scanner \
  -Dsonar.host.url=http://ci-sonarqube:9000 -Dsonar.projectKey=mock-ecommerce-frontend \
  -Dsonar.sources=src -Dsonar.exclusions='**/*.test.js' -Dsonar.javascript.lcov.reportPaths=coverage/lcov.info -Dsonar.qualitygate.wait=true -Dsonar.token="$SONAR_TOKEN"
jar -cMf "frontend-freestyle-${BUILD_NUMBER}.zip" -C build .
curl -fsS -u "$NEXUS_USER:$NEXUS_PASSWORD" --upload-file "frontend-freestyle-${BUILD_NUMBER}.zip" "http://ci-nexus:8081/repository/raw-snapshots/frontend/frontend-freestyle-${BUILD_NUMBER}.zip"
