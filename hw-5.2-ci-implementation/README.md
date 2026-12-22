# Homework 5.2 — CI implementation

## Layout and prerequisites

This implementation extends the Docker Desktop environment from homework 5.1. Jenkins, SonarQube, PostgreSQL and Nexus use named volumes; Jenkins communicates with SonarQube and Nexus through `ci-net`. This Docker deployment differs from the VirtualBox topology explicitly described in the assignment. Docker access from Jenkins uses the host Docker socket and therefore must be limited to trusted jobs.

The repository needs the provided `mock-project` source tree, the modified backend build and source files, the additional tests and `.dockerignore` files, and `hw-5.2-ci-implementation` from this submission. See [build process](docs/build-process.md) and [verification](docs/verification.md).

## Infrastructure

On a Windows Docker Desktop installation using the 5.1 files, start the 5.1 services first and apply `vm.max_map_count=524288` on the Docker Desktop Linux kernel. Build the Jenkins extension image from `infrastructure/jenkins/Dockerfile`, which adds JDK 17 and the GitHub Branch Source, Git Parameter, Active Choices and Stage View plugins to `shilets-ci-jenkins:5.1`.

Use the 5.1 Compose file and `infrastructure/jenkins.override.yml` together with `--no-build` to select the built image. Use the 5.1 Nexus Compose file and `infrastructure/nexus-registry.override.yml` together to publish the Docker registry connector on host loopback `127.0.0.1:5001`. The Nexus hosted Docker repository is `docker-hosted` on HTTP connector port 5001; the Jenkins CI user has only the repository permissions required for the lab. Loopback-only HTTP is a local lab choice, not a production registry configuration.

For example, from a PowerShell session in this directory, set `$lab51` to the absolute path of the 5.1 project and run:

```powershell
docker build -t shilets-ci-jenkins:5.2 infrastructure/jenkins
docker compose -p jenkins -f "$lab51/jenkins/docker-compose.yml" -f infrastructure/jenkins.override.yml up -d --no-build
docker compose -p nexus -f "$lab51/nexus/docker-compose.yml" -f infrastructure/nexus-registry.override.yml up -d
```

Use the same Compose project names and environment configuration as in the original 5.1 setup; check `docker ps` and the volume names before recreating services.

Restarting 5.1 using its Compose file alone removes the registry port mapping; reapply the override before using the 5.2 registry. Jenkins and Nexus keep their data in the existing named volumes. Verify actual network and port bindings after recreating containers.

## Jenkins jobs

- `lab52-freestyle-backend` and `lab52-freestyle-frontend`: Git checkout, build, tests, SonarQube with quality gate, versioned artifacts, and Nexus uploads. The Freestyle shell scripts are in `scripts/`; Jenkins publishes JUnit results and archives artifacts. Configure the jobs' Git source to the submitted branch after uploading the files.
- `lab52-backend` and `lab52-frontend`: GitHub multibranch jobs, with respective Jenkinsfiles in `backend-springboot` and `frontend-react`. Each discovers Git branches, builds and tests the source, runs analysis and waits for its quality gate, uploads a JAR or ZIP, and builds and pushes an image.
- `Jenkinsfile.parametrized`: a Pipeline from SCM using Git Parameter and Active Choices. Select a Git branch, one or more environments, and `backend`, `frontend`, or `both`. Builds and archives separate outputs per environment. `staging` and `production` frontend API URLs in the example are `.invalid` placeholders and must be replaced for a real deployment; this job does not deploy to those environments.

Configure the Jenkins tools `JDK17` (`/opt/jdk17`), `NodeJS`, `Maven` and `SonarScanner`. The Jenkins SonarQube server name is `SonarQube`; credentials IDs are `sonarqube-token-backend`, `sonarqube-token-frontend`, and `nexus-credentials`. These are IDs only. Configure actual secrets in Jenkins, not in this repository. For a fresh Nexus, accept its Community Edition EULA and create the Maven/Raw repositories from 5.1 and the Docker hosted repository with the Jenkins deploy role.

For each Freestyle job, configure Git checkout of the desired branch and bind the appropriate SonarQube token to `SONAR_TOKEN` and `nexus-credentials` to `NEXUS_USER` / `NEXUS_PASSWORD`. Run the matching `scripts/freestyle-*.sh` script from the workspace. Publish JUnit XML (`mock-project/backend-springboot/build/test-results/test/*.xml` or `mock-project/frontend-react/jest-junit.xml`) and archive the resulting JAR or ZIP. The scripts wait for the SonarQube quality gate and upload to Nexus. Configure the multibranch script paths as `hw-5.2-ci-implementation/backend-springboot/Jenkinsfile` and `hw-5.2-ci-implementation/frontend-react/Jenkinsfile`. Configure the parameterized job as Pipeline from SCM with script path `hw-5.2-ci-implementation/Jenkinsfile.parametrized` and run once to populate the parameter form.

The SonarQube Community Build does not provide independent branch analysis in the same project. These examples analyze each component against its configured project; take care when running branch analyses concurrently. The backend project's new-code baseline was set to its first full application analysis because a 5.1 smoke test had previously analyzed an unrelated sample in the same project. Quality gate checks remain enabled; existing issues and coverage remain visible.

## Webhook

`infrastructure/webhook-guard.py` accepts only POST requests to `/github-webhook/`, checks `X-Hub-Signature-256` using a local secret, and forwards valid payloads to Jenkins. `webhook-compose.yml` runs the guard and an outbound Cloudflare Quick Tunnel. Supply `WEBHOOK_SECRET` from a local ignored `.env` or `--env-file`; do not commit it. The temporary Quick Tunnel URL changes on restart and has no uptime guarantee. Create the GitHub webhook manually with that HTTPS URL, JSON content type, the same secret and push events. Confirm a delivery is successful and verify a commit automatically starts the intended pipeline.

Do not expose Jenkins directly. Only the guard is connected to the public tunnel. The signed GitHub ping was accepted with HTTP 200. A GitHub push automatically started both multibranch jobs, and backend and frontend builds completed successfully. See `docs/verification.md` for the local test results and remaining checks.

## Manual verification

Build the images as documented in [build process](docs/build-process.md). Pull images from the local registry with `docker pull 127.0.0.1:5001/frontend:<tag>` or the backend equivalent after authenticating. Frontend serves HTTP on container port 8080. For the backend, supply valid database settings and verify an API endpoint. Check Jenkins test reports and artifacts, SonarQube results, and Nexus repository contents.
