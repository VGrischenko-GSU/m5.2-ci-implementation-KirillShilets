# Verification

The following checks were run on the Docker Desktop environment on 22 December 2026. Local test jobs used a separate Git repository served inside Jenkins; the local `main` and `lab52-check` branches are test branches and are not GitHub builds.

| Check | Observed result |
| --- | --- |
| Backend Freestyle | `lab52-freestyle-backend` #2 succeeded; JUnit results and the JAR were published, analysis passed and the JAR was uploaded to Nexus. |
| Frontend Freestyle | `lab52-freestyle-frontend` #1 succeeded with JUnit results, a ZIP, SonarQube analysis and a Nexus upload. |
| Backend multibranch | `lab52-local-backend/main` #3 succeeded, including 69 tests, SonarQube quality gate, JAR upload and Docker image push. |
| Frontend multibranch | `lab52-local-frontend/main` #2 succeeded, including Jest tests, quality gate, ZIP upload and Docker image push. |
| Parameterized pipeline | `lab52-parameterized-local` #1 built backend for dev, #2 built frontend for dev and staging on `lab52-check`, and #4 built both applications for production and archived only that run's outputs. The environment names select build settings; these runs did not deploy. |
| Registry and containers | Images pushed to the local Nexus connector were pulled and started. Frontend `/` and backend `/api/tags` returned HTTP 200; backend used an ephemeral H2 database for the smoke test. |
| GitHub webhook | The guard accepted the GitHub ping and push deliveries over the Cloudflare tunnel with HTTP 200. Both multibranch jobs started from a GitHub push and completed successfully on revision `2e89facaf07925a8d0993ec06ad91da62d4987f4`: backend #1 ran 69 tests and frontend #1 ran 4 tests, with no failures. Both quality gates passed, artifacts were uploaded and Docker images were pushed to Nexus. The later commit adds only `.env.example`. |

The SonarQube backend baseline was reset to the first analysis of the real application after a prior 5.1 smoke test had analyzed a different sample in the same project. The quality gate was not disabled. Existing code coverage and issues remain separate from new-code results. The frontend still has pre-existing findings; a passing gate does not mean that all existing issues have been resolved.

The screenshots show Jenkins results from local test jobs and GitHub push-triggered runs, SonarQube project results, a Nexus upload and image tags. Capture the GitHub webhook configuration page separately without exposing its secret. A Quick Tunnel URL is temporary and changes when the tunnel restarts; update the GitHub webhook if that happens. Do not include webhook secrets or credentials in screenshots.

Useful checks after authenticating to the registry:

```sh
docker pull 127.0.0.1:5001/frontend:latest
docker pull 127.0.0.1:5001/backend:latest
docker run --rm -d --name lab52-frontend-check -p 127.0.0.1:18080:8080 127.0.0.1:5001/frontend:latest
curl -f http://127.0.0.1:18080/
docker stop lab52-frontend-check
```

To run the backend against the real application database, supply the database variables listed in [build-process.md](build-process.md), then request an API endpoint. The test H2 database verifies a smoke-test startup only and does not replace a MySQL integration test.
