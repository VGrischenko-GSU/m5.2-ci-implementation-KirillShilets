# Homework 5.2: CI Pipeline Implementation for Mock Project

**Aligned with:** Module 5 - CI/CD

## Overview

Implement continuous integration pipelines for the mock e-commerce application using Jenkins, SonarQube, Nexus Repository Manager, and Docker. All components run on virtual machines created in VirtualBox (the same lab environment set up in Homework 5.1) — no cloud provider account is required. This assignment covers building, testing, code quality analysis, artifact management, and automated Docker image builds. You will create various pipeline types including freestyle, multibranch, and parametrized pipelines to automate the CI process, and extend them with a Docker build/push stage that publishes images to a Nexus Docker registry.

**Duration:** 10-12 hours

## Prerequisites

- [ ] Completed Homework 5.1: CI Environment Configuration (Jenkins, SonarQube, Nexus deployed on VirtualBox VMs)
- [ ] Completed Module 5.1 presentations (Jenkins basics, SonarQube, Nexus)
- [ ] VirtualBox installed, with the Jenkins, SonarQube, and Nexus VMs from Homework 5.1 running and accessible
- [ ] Network connectivity between VirtualBox VMs configured (Host-only or Internal Network adapter) so Jenkins can reach SonarQube and Nexus
- [ ] Jenkins credentials configured for SonarQube and Nexus
- [ ] Docker installed and running on the Jenkins VM (or a separate build-agent VM in VirtualBox) so pipeline steps can execute `docker build`/`docker push`
- [ ] A Docker (hosted) repository created in Nexus for storing frontend and backend images
- [ ] Access to mock-project repository
- [ ] Understanding of Gradle build process (backend)
- [ ] Understanding of npm build process (frontend)
- [ ] Basic Docker knowledge
- [ ] Git repository with mock-project code

## Learning Objectives

By completing this assignment, you will:
1. Research and understand build processes for React and Spring Boot applications
2. Create freestyle Jenkins pipelines with artifact versioning
3. Implement multibranch pipelines with webhook triggers
4. Create parametrized pipelines with dynamic branch selection
5. Configure a Docker build/push pipeline stage running on a VirtualBox-hosted Jenkins agent
6. Implement automated Docker image tagging and pushing to a Nexus Docker registry

## Project Context

The mock e-commerce application (RealWorld Conduit) consists of:
- **Frontend**: React application located in `frontend-react/` directory (npm/node.js build)
  - Uses `package.json` for dependencies and build scripts
  - Build command: `npm run build`
  - Test command: `npm test`
- **Backend**: Spring Boot application located in `backend-springboot/` directory (Gradle build)
  - Uses `build.gradle` for dependencies and build configuration
  - Build command: `./gradlew build` (or `gradlew.bat build` on Windows)
  - Test command: `./gradlew test`
  - Uses Java 17 and Spring Boot 2.7.18
- **Database**: MySQL (for integration testing)

All CI tooling (Jenkins, SonarQube, Nexus) runs on VirtualBox virtual machines configured in Homework 7.1; Docker builds also run locally on one of these VMs rather than in any cloud service.

---

## Task 1: Research Build Processes and Create Freestyle Pipeline

**Objective:** Understand build processes and create a freestyle pipeline for the mock project with build, test, code scanning, and artifact upload.

### Subtask 1.1: Research Build Processes

**Goal:** Understand how to build both frontend and backend components

**Task Description:**
- Explore the backend Spring Boot application structure and Gradle configuration
- Explore the frontend React application structure and npm configuration
- Test build processes locally for both components
- Document build commands, dependencies, environment variables, and artifact locations
- Identify testing frameworks and coverage tools used
- Create comprehensive build process documentation

**Acceptance Criteria:**
- [ ] Build process documented for backend (Gradle)
- [ ] Build process documented for frontend (npm)
- [ ] All dependencies and prerequisites identified
- [ ] Build commands tested and verified locally
- [ ] Artifact structure and naming conventions documented
- [ ] Documentation created in `docs/build-process.md`

**Resources:**
- [Gradle User Guide](https://docs.gradle.org/current/userguide/userguide.html)
- [npm Documentation](https://docs.npmjs.com/)
- [Spring Boot Build Documentation](https://docs.spring.io/spring-boot/docs/current/reference/html/using.html#using.build-systems)
- [Create React App Documentation](https://create-react-app.dev/docs/getting-started/)

### Subtask 1.2: Create Freestyle Pipeline

**Goal:** Create a freestyle Jenkins job for the mock project

**Task Description:**
- Create freestyle project for backend build
- Configure source code management (Git repository)
- Configure build environment (agent selection, tool paths)
- Add build steps (Gradle build, test, assemble)
- Integrate SonarQube code scanning step
- Configure artifact archiving with versioning
- Configure post-build actions (test reports, quality gates)
- Set up artifact upload to Nexus repository
- Create similar freestyle project for frontend build
- Configure npm build steps for frontend
- Integrate SonarQube scanning for frontend (if applicable)
- Configure artifact upload to Nexus npm repository
- Test both pipelines end-to-end

**Acceptance Criteria:**
- [ ] Freestyle pipeline created for backend
- [ ] Freestyle pipeline created for frontend
- [ ] Source code checkout configured correctly
- [ ] Build steps execute successfully
- [ ] Tests run and results published
- [ ] SonarQube analysis integrated and working
- [ ] Artifacts archived with versioning
- [ ] Artifacts uploaded to Nexus repositories
- [ ] Quality gates configured and enforced

**Resources:**
- [Jenkins Freestyle Projects](https://www.jenkins.io/doc/book/pipeline/freestyle-project/)
- [Gradle Plugin](https://plugins.jenkins.io/gradle/)
- [NodeJS Plugin](https://plugins.jenkins.io/nodejs/)
- [SonarQube Scanner Plugin](https://plugins.jenkins.io/sonar/)

---

## Task 2: Multibranch Pipeline with Webhook

**Objective:** Create a multibranch pipeline that automatically triggers on Git commits via webhook

### Subtask 2.1: Create Jenkinsfile

**Goal:** Create Pipeline as Code scripts for automated builds

**Task Description:**
- Create Jenkinsfile for backend application
- Define pipeline stages (checkout, build, test, SonarQube analysis, assemble, upload to Nexus)
- Configure environment variables and credentials
- Add quality gate check after SonarQube analysis
- Create Jenkinsfile for frontend application
- Configure npm build steps and testing
- Add artifact archiving and Nexus upload
- Test Jenkinsfiles locally or in Jenkins
- Commit Jenkinsfiles to repository

**Acceptance Criteria:**
- [ ] Jenkinsfile created for backend
- [ ] Jenkinsfile created for frontend
- [ ] All required stages defined
- [ ] Credentials properly referenced
- [ ] Quality gates integrated
- [ ] Artifact upload configured
- [ ] Jenkinsfiles committed to repository

**Resources:**
- [Jenkins Pipeline Syntax](https://www.jenkins.io/doc/book/pipeline/syntax/)
- [Pipeline Best Practices](https://www.jenkins.io/doc/book/pipeline/pipeline-best-practices/)
- [Jenkinsfile Examples](https://www.jenkins.io/doc/pipeline/examples/)

### Subtask 2.2: Configure Multibranch Pipeline

**Goal:** Set up multibranch pipeline job in Jenkins

**Task Description:**
- Create multibranch pipeline job in Jenkins
- Configure branch source (Git repository)
- Set up branch discovery behavior (all branches)
- Configure pull request discovery (if applicable)
- Set Jenkinsfile location for each component
- Configure scan triggers (periodic or webhook-based)
- Scan repository to discover branches
- Verify pipeline is created for each branch
- Test pipeline execution on different branches

**Acceptance Criteria:**
- [ ] Multibranch pipeline job created
- [ ] Branch source configured correctly
- [ ] Branch discovery working
- [ ] Pull request discovery configured (if applicable)
- [ ] Jenkinsfiles detected and loaded
- [ ] Pipelines created for discovered branches
- [ ] Scan triggers configured

**Resources:**
- [Multibranch Pipeline Guide](https://www.jenkins.io/doc/book/pipeline/multibranch/)
- [Branch Source Configuration](https://www.jenkins.io/doc/book/pipeline/multibranch/#branch-sources)

### Subtask 2.3: Configure Git Webhook

**Goal:** Set up automatic pipeline triggers on code commits

**Task Description:**
- Install GitHub/GitLab plugin in Jenkins if needed
- Configure webhook in Git repository (GitHub/GitLab)
- Set webhook URL to Jenkins multibranch pipeline endpoint
- Configure webhook events (push events)
- Configure secret token for webhook security
- Add webhook URL to Jenkins job configuration
- Test webhook by making a commit
- Verify pipeline triggers automatically
- Check build logs to confirm webhook trigger

**Acceptance Criteria:**
- [ ] Webhook configured in Git repository
- [ ] Webhook URL points to correct Jenkins endpoint
- [ ] Webhook events configured (push events)
- [ ] Secret token configured for security
- [ ] Webhook tested and working
- [ ] Pipelines trigger automatically on commits
- [ ] Build logs show webhook trigger information

**Resources:**
- [GitHub Webhook Configuration](https://www.jenkins.io/doc/book/pipeline/multibranch/#github-webhook-configuration)
- [GitLab Webhook Configuration](https://www.jenkins.io/doc/book/pipeline/multibranch/#gitlab-webhook-configuration)
- [Jenkins Security Overview](https://www.jenkins.io/doc/book/security/)

---

## Task 3: Parametrized Pipeline with Dynamic Branch Selection

**Objective:** Create a parametrized pipeline with dynamic branch selection and environment-based build configuration that supports building both frontend and backend applications from mock-project

### Subtask 3.1: Create Parametrized Pipeline Script

**Goal:** Implement pipeline with dynamic parameters for both frontend and backend applications

**Task Description:**
- Create parametrized Jenkinsfile that supports building both frontend and backend applications from mock-project
- Implement dynamic branch selection from Git repository
- Configure multi-select environment parameter (dev, staging, production)
- Add build type parameter (backend, frontend, both)
- Use Active Choices plugin or Groovy script for dynamic branch list
- Implement logic to fetch branches from Git repository
- Configure build stages for selected environments (build configuration based on environment)
- For backend: Configure Gradle build steps (`./gradlew build`, `./gradlew test`)
- For frontend: Configure npm build steps (`npm install`, `npm run build`, `npm test`)
- Add conditional logic to build selected components (backend, frontend, or both)
- Configure artifact handling for both applications
- Test parameter functionality with different combinations

**Acceptance Criteria:**
- [ ] Parametrized pipeline script created for both frontend and backend
- [ ] Branch parameter dynamically populated from Git
- [ ] Environment multiselect parameter functional
- [ ] Build type parameter implemented (backend, frontend, both)
- [ ] Backend Gradle build steps configured correctly
- [ ] Frontend npm build steps configured correctly
- [ ] Conditional logic works for building selected components
- [ ] Pipeline executes with selected parameters
- [ ] Both applications can be built independently or together
- [ ] Documentation created for parameter usage

**Resources:**
- [Jenkins Parameters](https://www.jenkins.io/doc/book/pipeline/syntax/#parameters)
- [Active Choices Plugin](https://plugins.jenkins.io/uno-choice/)
- [Pipeline Parameter Best Practices](https://www.jenkins.io/doc/book/pipeline/pipeline-best-practices/#parameters)

### Subtask 3.2: Test Parametrized Pipeline

**Goal:** Verify parametrized pipeline works with various parameter combinations

**Task Description:**
- Create pipeline job using parametrized Jenkinsfile
- Test pipeline with different branch selections
- Test with different environment combinations
- Verify build execution for backend only
- Verify build execution for frontend only
- Verify build execution for both applications together
- Test error handling for invalid parameters
- Verify Gradle build works correctly for backend
- Verify npm build works correctly for frontend
- Document test results and any issues found

**Acceptance Criteria:**
- [ ] Pipeline job created with parametrized script
- [ ] All parameter combinations tested (backend, frontend, both)
- [ ] Dynamic branch selection verified
- [ ] Environment multiselect working correctly
- [ ] Build type selection functional for all options
- [ ] Backend Gradle build tested and working
- [ ] Frontend npm build tested and working
- [ ] Both applications build successfully when "both" is selected
- [ ] Test results documented

**Resources:**
- [Jenkins Pipeline Testing](https://www.jenkins.io/doc/book/pipeline/development/#testing-pipelines)

---

## Task 4: Docker Image Build & Push Pipeline (Jenkins on VirtualBox)

**Objective:** Extend the Jenkins pipelines to build Docker images for the frontend and backend applications and push them to a Nexus Docker registry running in your VirtualBox lab environment.

### Subtask 4.1: Configure Docker Access and Nexus Docker Registry

**Goal:** Prepare the Jenkins VM and Nexus for Docker image builds

**Task Description:**
- Verify Docker is installed and the Docker daemon is running on the Jenkins VM (or a dedicated build-agent VM) in VirtualBox
- Grant the Jenkins service user permission to run Docker commands (e.g., add it to the `docker` group)
- Create a Docker (hosted) repository in Nexus Repository Manager for storing frontend and backend images
- Configure the Nexus Docker connector port and, if using a self-signed certificate, add the registry as an insecure registry on the Jenkins VM's Docker daemon
- Create Jenkins credentials for authenticating to the Nexus Docker registry
- Verify VirtualBox network connectivity between the Jenkins VM and the Nexus VM (Host-only/Internal Network adapter)
- Manually test `docker login` and a sample `docker push` against the Nexus Docker registry from the Jenkins VM
- Document the Nexus Docker registry host:port for use in Jenkinsfiles

**Acceptance Criteria:**
- [ ] Docker installed and running on the Jenkins/build-agent VM
- [ ] Jenkins can execute Docker CLI commands (permissions confirmed)
- [ ] Nexus Docker (hosted) repository created and reachable
- [ ] Jenkins credentials created for the Nexus Docker registry
- [ ] VirtualBox network connectivity verified between Jenkins and Nexus VMs
- [ ] Manual `docker login`/`docker push` test against Nexus succeeds
- [ ] Nexus Docker registry address documented

**Resources:**
- [Nexus Repository — Docker Registry Format](https://help.sonatype.com/repomanager3/nexus-repository-administration/formats/docker-registry)
- [Docker — Insecure Registries](https://docs.docker.com/registry/insecure/)
- [VirtualBox Networking Guide](https://www.virtualbox.org/manual/ch06.html)

### Subtask 4.2: Create Dockerfiles and Add Docker Stages to the Jenkinsfiles

**Goal:** Define how each application's Docker image is built and add build/push logic to the pipelines

**Task Description:**
- Create a `Dockerfile` for the backend Spring Boot app (multi-stage build recommended: Gradle build stage + slim JRE runtime image)
- Create a `Dockerfile` for the frontend React app (build stage with npm + Nginx/serve runtime stage)
- Extend the backend Jenkinsfile (from Task 2) with a Docker build stage using `docker build`
- Extend the frontend Jenkinsfile the same way
- Extract commit hash and branch name from Jenkins environment variables (`env.GIT_COMMIT`, `env.BRANCH_NAME`)
- Tag Docker images with commit hash + branch name, and also `latest`
- Add a stage that logs in to the Nexus Docker registry using the stored Jenkins credentials and pushes the tagged images
- Repeat for both frontend and backend
- Test the build & push stages locally on the Jenkins VM before wiring them into the full pipeline

**Acceptance Criteria:**
- [ ] `Dockerfile` created for backend
- [ ] `Dockerfile` created for frontend
- [ ] Backend Jenkinsfile includes Docker build & push stages
- [ ] Frontend Jenkinsfile includes Docker build & push stages
- [ ] Commit hash extraction working
- [ ] Branch name extraction working
- [ ] Docker images tagged correctly (branch-commit, latest)
- [ ] Docker images pushed to the Nexus Docker registry

**Resources:**
- [Docker Pipeline Plugin](https://plugins.jenkins.io/docker-workflow/)
- [Dockerfile Reference](https://docs.docker.com/reference/dockerfile/)
- [Multi-stage Builds](https://docs.docker.com/build/building/multi-stage/)

### Subtask 4.3: Automate and Verify the Docker Build/Push Stage

**Goal:** Make sure Docker builds run automatically as part of the CI pipeline and images land correctly in Nexus

**Task Description:**
- Wire the Docker build/push stage into the multibranch pipeline so it runs automatically after tests and SonarQube analysis pass
- Decide and configure whether the Docker stage runs on every branch or only on specific branches (e.g., `main`)
- Verify webhook-triggered builds (from Task 2) also run the Docker build/push stage
- Test end-to-end: commit → webhook → Jenkins pipeline → build/test → SonarQube → Nexus artifact upload → Docker build → Docker push
- Verify the images are visible in the Nexus Docker repository browser with the correct tags
- Document how to pull and run the built images locally (e.g., `docker pull <nexus-host>:<port>/backend:latest`)

**Acceptance Criteria:**
- [ ] Docker build/push stage integrated into the multibranch pipeline
- [ ] Docker stage triggers automatically via webhook
- [ ] End-to-end pipeline run verified for backend and frontend
- [ ] Docker images visible in Nexus with correct tags (commit hash + branch, latest)
- [ ] Instructions documented for pulling/running images locally

**Resources:**
- [Nexus Repository — Docker Registry Format](https://help.sonatype.com/repomanager3/nexus-repository-administration/formats/docker-registry)
- [Jenkins Pipeline Syntax](https://www.jenkins.io/doc/book/pipeline/syntax/)

---

## Acceptance Criteria

### Task 1: Research Build Processes and Freestyle Pipeline
- [ ] Build processes documented for both frontend and backend
- [ ] Freestyle pipeline builds project with artifact versioning
- [ ] Code scanning using SonarQube integrated
- [ ] Build artifacts uploaded to Nexus

### Task 2: Multibranch Pipeline with Webhook
- [ ] Multibranch pipeline created and functional
- [ ] Jenkinsfiles created for backend and frontend
- [ ] Webhook triggers Jenkins builds automatically on commits
- [ ] Pipelines created for all branches
- [ ] Quality gates enforced

### Task 3: Parametrized Pipeline
- [ ] Parametrized pipeline with dynamic branch selection works
- [ ] Branch list populated dynamically from Git repository
- [ ] Environment multiselect parameter functional
- [ ] Build type parameter working
- [ ] Environment-based build configuration working

### Task 4: Docker Build & Push (Jenkins/Nexus)
- [ ] Docker build & push stages added to Jenkins pipelines for frontend and backend
- [ ] Dockerfiles correctly build application images
- [ ] Docker images tagged with commit hash and branch name
- [ ] Docker images pushed to the Nexus Docker registry
- [ ] Webhook triggers the Docker build/push stage automatically

## Submission Instructions

1. Create your repository from the template repo: use the **"Use this template"** option on the template repository and name your new repository `m5.2-ci-implementation-<your-github-username>` (replace `<your-github-username>` with your actual GitHub username, e.g. `m5.2-ci-implementation-ivanov`)

2. Create a new branch: `homework-5.2-ci-implementation`

3. Create a folder: `hw-5.2-ci-implementation/` with the following structure:
   ```
   hw-5.2-ci-implementation/
   ├── README.md
   ├── docs/
   │   └── build-process.md
   ├── backend-springboot/
   │   ├── Jenkinsfile
   │   └── Dockerfile
   ├── frontend-react/
   │   ├── Jenkinsfile
   │   └── Dockerfile
   ├── Jenkinsfile.parametrized
   └── screenshots/
       ├── freestyle-pipeline-config.png
       ├── multibranch-pipeline.png
       ├── webhook-configuration.png
       ├── parametrized-pipeline.png
       ├── docker-build-push.png
       ├── sonarqube-integration.png
       ├── nexus-upload.png
       └── nexus-docker-images.png
   ```

4. Include all deliverables:
   - **docs/build-process.md**: Complete build process documentation for frontend (npm) and backend (Gradle)
   - **backend-springboot/Jenkinsfile**: Multibranch pipeline script for the backend Spring Boot application, including build, test, SonarQube analysis, Nexus artifact upload, and the Docker build/push stages
   - **frontend-react/Jenkinsfile**: Multibranch pipeline script for the frontend React application, with the same stages
   - **Jenkinsfile.parametrized**: Parametrized pipeline script with dynamic branch selection supporting both frontend and backend applications
   - **backend-springboot/Dockerfile**: Docker image definition for the backend application
   - **frontend-react/Dockerfile**: Docker image definition for the frontend application
   - **screenshots/**: Screenshots of all pipeline configurations, executions, and results

5. Create a Pull Request with title: "HW 5.2: CI Implementation for Mock Project - [Your Name]"

6. Tag your trainer as reviewer

## Grading Criteria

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

## Bonus Challenges

- Implement Blue-Green deployment strategy in parametrized pipeline
- Add automated rollback mechanism
- Integrate security scanning (Trivy, Snyk) into the Docker build stage
- Create Jenkins shared library for reusable pipeline steps
- Implement automated performance testing
- Add deployment notifications to Slack/Email
- Automate VirtualBox VM provisioning for the whole CI stack with infrastructure-as-code tooling (e.g., Vagrant + Ansible)
- Implement a GitOps workflow with ArgoCD, deploying to a local Kubernetes cluster (e.g., k3s/minikube) running in a VirtualBox VM

## Resources

- [Jenkins Pipeline Syntax](https://www.jenkins.io/doc/book/pipeline/syntax/)
- [SonarQube Documentation](https://docs.sonarqube.org/)
- [Nexus Repository Manager](https://help.sonatype.com/repomanager3)
- [Nexus Repository — Docker Registry Format](https://help.sonatype.com/repomanager3/nexus-repository-administration/formats/docker-registry)
- [Docker Documentation](https://docs.docker.com/)
- [VirtualBox User Manual](https://www.virtualbox.org/manual/UserManual.html)

## Tips

- **Verify CI environment** - Ensure Jenkins, SonarQube, and Nexus are properly configured and reachable across your VirtualBox VMs from previous homework
- **Test each component individually** - Verify SonarQube, Nexus, and Docker work before integrating
- **Use version control** - Commit Jenkinsfiles and Dockerfiles to repository
- **Document everything** - Screenshots and notes will help during troubleshooting
- **Test webhooks locally** - Use tools like ngrok to test webhooks during development
- **Monitor builds** - Check build logs regularly to catch issues early
- **Use credentials binding** - Never hardcode passwords or tokens in pipeline scripts
- **Tag Docker images properly** - Include branch name and commit hash for traceability
- **Mind VM resources** - Docker builds are CPU/RAM-intensive; allocate enough resources to the Jenkins/build-agent VM in VirtualBox
