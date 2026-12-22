FROM eclipse-temurin:17-jdk-jammy AS jdk17
FROM shilets-ci-jenkins:5.1
USER root
COPY --from=jdk17 /opt/java/openjdk /opt/jdk17
RUN jenkins-plugin-cli --plugins github-branch-source git-parameter uno-choice pipeline-stage-view
USER jenkins
