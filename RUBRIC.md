## Rubric for Homework 5.2: CI Implementation for Mock Project

### Criteria

1. **Pipeline Implementation (50 Points)**
   - **5 Points**: The build processes are researched and documented in `docs/build-process.md` — the frontend (npm) and backend (Gradle) build, test, and packaging commands, with the produced artifacts and their locations.
   - **15 Points**: A freestyle job is configured for each application (source code management, build steps, post-build actions) and builds and uploads the artifacts to Nexus; the configuration and a successful build are shown in screenshots.
   - **15 Points**: Multibranch pipelines for the frontend and backend use the Jenkinsfiles committed to the repository, discover branches automatically, and are triggered by a Git webhook; the webhook configuration and an automatically triggered build are shown.
   - **10 Points**: `Jenkinsfile.parametrized` provides dynamic parameters — the branch list is fetched from the Git repository, and the application and environment are selectable — with validation, and runs successfully for both applications; the parameter form and a successful run are shown.
   - **5 Points**: SonarQube analysis is integrated into the pipelines, with the token taken from Jenkins credentials, and the results are visible in SonarQube.

2. **Docker Build & Push (35 Points)**
   - **15 Points**: Docker build and push stages are added to the pipelines; the registry credentials are taken from Jenkins credentials and never hardcoded; the stages run automatically on a webhook-triggered build.
   - **15 Points**: The backend and frontend Dockerfiles are properly configured — multi-stage builds, appropriate base images, `.dockerignore`, a non-root user where applicable — and the images run correctly.
   - **5 Points**: The images are tagged for traceability (for example, branch name and short commit hash, with `latest` only from the main branch) and pushed to the Nexus Docker registry; the images and tags are visible in the Nexus repository browser.

3. **Documentation and Testing (15 Points)**
   - **8 Points**: All processes are documented in `README.md` — the pipeline types and their stages, the credentials used (without secrets), the tagging scheme, and how to trigger each pipeline.
   - **5 Points**: Screenshots cover every pipeline configuration and execution, the webhook, the SonarQube results, the Nexus artifact uploads, and the Docker images, and they match the current state of the code.
   - **2 Points**: The testing and verification commands (for example, `docker pull`/`docker run` of the pushed images, `curl` checks) are documented and verified; the repository and Pull Request follow the Submission Instructions.

---

### Total Points: 100 base + 10 bonus

### Bonus Challenges (Up to +10 Points)

Each completed challenge from the Bonus Challenges list earns +5 points; the bonus total is capped at +10 points (any two challenges).

- **+5 Points**: Blue-green deployment strategy in the parametrized pipeline.
- **+5 Points**: Automated rollback mechanism.
- **+5 Points**: Security scanning (Trivy, Snyk) integrated into the Docker build stage, with the scan report.
- **+5 Points**: A Jenkins shared library for reusable pipeline steps.
- **+5 Points**: Automated performance testing.
- **+5 Points**: Deployment notifications to Slack or email, with evidence that a notification was received.
- **+5 Points**: The CI stack VMs provisioned with infrastructure-as-code tooling (for example, Vagrant + Ansible).
- **+5 Points**: A GitOps workflow with ArgoCD deploying to a local Kubernetes cluster.

---

### Evaluation Guidelines

- **Exceeds Expectations (90–110%)**: All pipeline types work and are triggered as required; the webhook, SonarQube, and Nexus integrations are verified; Docker images are built, tagged for traceability, and pushed automatically; documentation and screenshots match the code; bonus work attempted.
- **Meets Expectations (70–89%)**: Freestyle, multibranch, and parametrized pipelines work; Docker images are built and pushed; minor gaps in the webhook, dynamic parameters, tagging, or screenshots.
- **Needs Improvement (50–69%)**: One pipeline type missing or not working; the webhook or dynamic parameters not implemented; Docker build/push incomplete; screenshots outdated or missing.
- **Unsatisfactory (<50%)**: Most pipelines missing or not functional; no Docker build/push; credentials hardcoded in pipeline scripts; documentation and evidence largely missing.
