#!/bin/bash
CONFIG_DIR="/home/node/.openclaw"
AGENT_DIR="$CONFIG_DIR/agents/main/agent"
mkdir -p "$AGENT_DIR"
mkdir -p "$CONFIG_DIR/workspace"
if [ ! -f "$CONFIG_DIR/openclaw.json" ]; then
  if [ -z "$API_KEY" ] || [ -z "$PROVIDER" ]; then
    echo "ERROR: API_KEY and PROVIDER are required."
    exit 1
  fi
  GATEWAY_TOKEN=$(cat /proc/sys/kernel/random/uuid | tr -d '-')
  echo "Generating config..."
  cat > "$CONFIG_DIR/openclaw.json" <<EOF
{
  "wizard": {
    "lastRunAt": "$(date -u +%Y-%m-%dT%H:%M:%S.000Z)",
    "lastRunVersion": "2026.2.15",
    "lastRunCommand": "configure",
    "lastRunMode": "local"
  },
  "commands": {
    "native": "auto",
    "nativeSkills": "auto"
  },
  "agents": {
    "defaults": {
      "model": {
        "primary": "${OPENCLAW_MODEL:-google/gemini-2.5-flash}"
      },
      "workspace": "$CONFIG_DIR/workspace"
    }
  },
  "gateway": {
    "port": 18789,
    "mode": "local",
    "bind": "loopback",
    "controlUi": {
      "enabled": true,
      "allowInsecureAuth": true,
      "dangerouslyDisableDeviceAuth": true
    },
    "auth": {
      "mode": "token",
      "token": "$GATEWAY_TOKEN"
    },
    "trustedProxies": ["192.168.65.0/24", "172.17.0.0/16"]
  },
  "browser": {
    "enabled": true,
    "profiles": {
      "chrome": {
        "driver": "extension",
        "color": "#4A90D9",
        "cdpUrl": "http://127.0.0.1:18792"
      }
    }
  }
}
EOF
  cat > "$AGENT_DIR/auth-profiles.json" <<EOF
{
  "version": 1,
  "profiles": {
    "${PROVIDER}:default": {
      "type": "api_key",
      "provider": "${PROVIDER}",
      "key": "${API_KEY}"
    }
  },
  "lastGood": {
    "${PROVIDER}": "${PROVIDER}:default"
  }
}
EOF
  echo "==========================================="
  echo "OpenClaw configured!"
  echo "Open: http://localhost:18789/?token=$GATEWAY_TOKEN"
  echo "==========================================="
fi
exec openclaw gateway --allow-unconfigured --bind loopback
