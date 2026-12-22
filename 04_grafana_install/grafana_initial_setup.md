# Grafana Installation and Initial Setup

## 1. Overview

Grafana is used to query and visualize metrics from data sources such as Prometheus.

## 2. Installation

Grafana was installed on Ubuntu Server using the configured APT repository:

```bash
sudo apt update
sudo apt install grafana -y
```

## 3. Service Management

Enable and start Grafana:

```bash
sudo systemctl enable --now grafana-server
```

Check service status:

```bash
systemctl status grafana-server
```

Check the HTTP listener:

```bash
sudo ss -tulpn | grep :3000
```

## 4. Web Interface

Grafana listens on TCP port 3000.

The VM host-only address is `192.168.56.101`. From the Windows host, open:

`http://192.168.56.101:3000`

The firewall allows access to port 3000 from the host-only address `192.168.56.1`.

## 5. Initial Login and Security

Logged in with the initial Grafana administrator account and changed the default password during the first login.

Credentials are intentionally not stored in this repository.

## 6. Health Verification

Verified Grafana using its health API:

```bash
curl http://127.0.0.1:3000/api/health
```

The API returned a healthy database status.

## 7. Result

Grafana is installed, enabled, and running.
The web interface is reachable from the Windows host through the host-only network.
