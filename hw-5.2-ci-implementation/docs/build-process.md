# Build process

## Layout

The repository contains `mock-project/backend-springboot` and `mock-project/frontend-react`. The CI definitions and Dockerfiles are in `hw-5.2-ci-implementation`. The original frontend is a React 16 application using Create React App 1.1.1; the backend is Spring Boot 2.7.18 and targets Java 17 with Gradle Wrapper 7.6.

## Backend

Prerequisites: JDK 17, network access to Gradle distribution and Maven Central. From `mock-project/backend-springboot`:

```sh
chmod +x gradlew
./gradlew --no-daemon clean test bootJar
```

Tests use JUnit 4, Spring Test, REST Assured and an H2 in-memory database configured in `src/test/resources`; the main application expects MySQL variables `DB_URL`, `DB_PORT`, `DB_NAME`, `DB_USERNAME`, and `DB_PASSWORD`. The test configuration does not demonstrate a MySQL integration test. The Spring Boot executable JAR is written under `build/libs/`, JUnit XML under `build/test-results/test/`, and JaCoCo XML under `build/reports/jacoco/test/jacocoTestReport.xml`. The Gradle configuration enables JaCoCo XML and HTML reports.

For Gradle 7.6 on this JDK the CI sets `JAVA_TOOL_OPTIONS='-Xmx768m --add-opens=java.prefs/java.util.prefs=ALL-UNNAMED'`. The added tests cover serialization failure propagation and separate UTC calendars for date conversions. Do not copy passwords or real tokens into source files.

## Frontend

Prerequisites: Node.js and npm; the verified standalone Docker build used Node 18. The Jenkins tool `NodeJS` is used in CI. In `mock-project/frontend-react`:

```sh
export CI=true NODE_OPTIONS=--openssl-legacy-provider
npm ci --no-audit --no-fund --legacy-peer-deps
npm run build
npm test -- --watch=false --runInBand --coverage --json --outputFile=jest-results.json
```

`npm run build` creates the deployable static files in `build/`. CI packages them as a versioned ZIP. Jest writes coverage to `coverage/lcov.info`, which is passed to SonarQube. `scripts/jest-json-to-junit.js` converts Jest's JSON output into JUnit XML for Jenkins. The added reducer tests cover request state, success, validation failure and page reset. `REACT_APP_API_ROOT` selects the backend URL when building the frontend; values for non-local environments in the parameterized example are placeholders, not live deployments.

The frontend dependency set is old and requires compatibility flags; this laboratory does not upgrade the application dependencies. Node 18 is used to reproduce the provided application build, not as a recommendation for new production projects.

## Image builds

From the repository root:

```sh
docker build -f hw-5.2-ci-implementation/backend-springboot/Dockerfile -t backend:check mock-project/backend-springboot
docker build -f hw-5.2-ci-implementation/frontend-react/Dockerfile -t frontend:check mock-project/frontend-react
```

Both Dockerfiles use separate build and runtime stages. The backend runtime uses a non-root JRE account; the frontend runtime is the unprivileged Nginx image and listens on container port 8080. The backend needs a configured database. CI creates tags from a sanitized branch name and 12-character commit ID; only `main` additionally pushes `latest`.
