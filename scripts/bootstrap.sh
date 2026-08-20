#!/bin/bash
set -euxo pipefail

AZP_URL="${ado_org_service_url}"
AZP_TOKEN="${ado_personal_access_token}"
AZP_POOL="${pool_name}"
AGENT_COUNT="${agent_count}"
AGENT_DIR="/opt/azagent"
AGENT_USER="azagent"

export DEBIAN_FRONTEND=noninteractive
apt-get update -y
apt-get install -y docker.io git curl unzip ca-certificates

id -u $${AGENT_USER} &>/dev/null || useradd -m -s /bin/bash $${AGENT_USER}
usermod -aG docker $${AGENT_USER}
echo "$${AGENT_USER} ALL=(ALL) NOPASSWD:ALL" > /etc/sudoers.d/$${AGENT_USER}
chmod 440 /etc/sudoersokterminal come.d/$${AGENT_USER}

AGENT_VERSION="$(curl -s https://api.github.com/repos/microsoft/azure-pipelines-agent/releases/latest | grep -oP '"tag_name":\s*"\K[^"]+')"
if [ -z "$${AGENT_VERSION}" ]; then AGENT_VERSION="5.277.0"; fi
AGENT_VERSION="$${AGENT_VERSION#v}"
AGENT_URL="https://download.agent.dev.azure.com/agent/$${AGENT_VERSION}/vsts-agent-linux-x64-$${AGENT_VERSION}.tar.gz"

mkdir -p "$${AGENT_DIR}"
cd "$${AGENT_DIR}"
curl -sL -o agent.tar.gz "$${AGENT_URL}"

for i in $(seq 1 "$${AGENT_COUNT}"); do
  AGENT_HOME="$${AGENT_DIR}/a$${i}"
  AGENT_NAME="agent-$(printf '%02d' "$${i}")"
  mkdir -p "$${AGENT_HOME}"
  tar -xzf agent.tar.gz -C "$${AGENT_HOME}"
  chown -R "$${AGENT_USER}:$${AGENT_USER}" "$${AGENT_HOME}"
  cd "$${AGENT_HOME}"
  sudo -u "$${AGENT_USER}" ./config.sh --unattended \
    --url "$${AZP_URL}" \
    --auth PAT \
    --token "$${AZP_TOKEN}" \
    --pool "$${AZP_POOL}" \
    --agent "$${AGENT_NAME}" \
    --work "_work" \
    --replace \
    --acceptTeeEula
  sudo -u "$${AGENT_USER}" bash -c "cd '$${AGENT_HOME}' && sudo ./svc.sh install '$${AGENT_USER}' && sudo ./svc.sh start"
done

rm -f "$${AGENT_DIR}/agent.tar.gz"
