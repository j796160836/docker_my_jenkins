FROM jenkins/jenkins:2.555.2-lts-jdk21

RUN jenkins-plugin-cli --latest true --clean-download-directory --plugins workflow-aggregator git git-client docker-workflow credentials-binding plain-credentials ssh-credentials schedule-build ldap active-directory mailer http_request email-ext ws-cleanup hashicorp-vault-plugin

USER root

RUN apt update -y && \
    apt install -y ca-certificates curl gnupg && \
    install -m 0755 -d /etc/apt/keyrings && \
    curl -fsSL https://download.docker.com/linux/debian/gpg | \
        gpg --dearmor -o /etc/apt/keyrings/docker.gpg && \
    chmod a+r /etc/apt/keyrings/docker.gpg && \
    echo "deb [arch=$(dpkg --print-architecture) signed-by=/etc/apt/keyrings/docker.gpg] \
        https://download.docker.com/linux/debian \
        $(. /etc/os-release && echo "$VERSION_CODENAME") stable" | \
        tee /etc/apt/sources.list.d/docker.list > /dev/null && \
    apt update -y && \
    apt install -y docker-ce-cli docker-buildx-plugin docker-compose-plugin && \
    apt clean all

EXPOSE 8080
