<div align="center">

# 📊 Production Monitoring & Observability Platform

### Built by [Humesh Deshmukh](https://github.com/humeshdeshmukh) · DevOps Portfolio Project #2

[![Kubernetes](https://img.shields.io/badge/Kubernetes-326CE5?style=for-the-badge&logo=kubernetes&logoColor=white)](https://kubernetes.io)
[![Prometheus](https://img.shields.io/badge/Prometheus-E6522C?style=for-the-badge&logo=prometheus&logoColor=white)](https://prometheus.io)
[![Grafana](https://img.shields.io/badge/Grafana-F46800?style=for-the-badge&logo=grafana&logoColor=white)](https://grafana.com)
[![OpenTelemetry](https://img.shields.io/badge/OpenTelemetry-000000?style=for-the-badge&logo=opentelemetry&logoColor=white)](https://opentelemetry.io)
[![Python](https://img.shields.io/badge/Python-3776AB?style=for-the-badge&logo=python&logoColor=white)](https://python.org)
[![Helm](https://img.shields.io/badge/Helm-0F1689?style=for-the-badge&logo=helm&logoColor=white)](https://helm.sh)
[![Docker](https://img.shields.io/badge/Docker-2496ED?style=for-the-badge&logo=docker&logoColor=white)](https://docker.com)

![Status](https://img.shields.io/badge/Status-✅%20Fully%20Operational-brightgreen?style=flat-square)
![Stage](https://img.shields.io/badge/Portfolio%20Stage-Junior%20DevOps%20Engineer-blue?style=flat-square)
![Project](https://img.shields.io/badge/Project-2%20of%2010-orange?style=flat-square)

> A **production-grade observability platform** deployed on Kubernetes that provides full-stack visibility into application performance through the **3 pillars of observability** — Metrics, Logs, and Distributed Traces.

</div>

---

## 👋 About This Project

Hi, I'm **Humesh Deshmukh** — a DevOps Engineer building a 10-project portfolio that covers the full spectrum of modern cloud-native engineering. This is **Project 2**, where I designed and deployed a complete observability stack from scratch on Kubernetes.

The goal was simple but challenging: **monitor everything**. I instrumented a real Flask microservice with OpenTelemetry, wired up Prometheus for metrics, Loki for logs, Tempo for traces, and tied it all together in Grafana — the same stack used by companies like Grafana Labs, Cloudflare, and major SREs worldwide.

### 🔗 Portfolio Links

| | |
|---|---|
| 🌐 **Portfolio** | [humeshdeshmukh.dev](https://github.com/humeshdeshmukh) |
| 💼 **LinkedIn** | [linkedin.com/in/humeshdeshmukh](https://linkedin.com/in/humeshdeshmukh) |
| 🐙 **GitHub** | [github.com/humeshdeshmukh](https://github.com/humeshdeshmukh) |
| 📧 **Email** | <humeshdeshmukh@gmail.com> |

---

## 🎯 What I Built & Why It Matters

| What I Did | Skill Demonstrated |
|---|---|
| Instrumented Flask app with OTel SDK | Application Performance Monitoring (APM) |
| Deployed Prometheus with ServiceMonitor CRDs | Kubernetes-native metric collection |
| Set up Loki + Promtail log pipeline | Centralized log management |
| Deployed Tempo for distributed tracing | Root cause analysis capability |
| Built custom Grafana dashboards | Data visualization & SRE practices |
| Wrote AlertManager rules with routing | Incident alerting & on-call readiness |
| Containerized app with multi-stage Dockerfile | Secure, minimal production images |
| Automated full stack deploy via Helm + bash | Infrastructure as Code mindset |

---

## 🏗️ Architecture

```
┌──────────────────────────────────────────────────────────┐
│                     Kubernetes Cluster                    │
│                                                          │
│  ┌─────────────────────────────────────┐                 │
│  │         product-catalog (Flask App)  │  ← My App      │
│  │           2 replicas · NodePort      │                 │
│  └──────┬──────────────┬───────────────┘                 │
│         │              │              │                   │
│      /metrics       OTLP gRPC     stdout (JSON logs)     │
│         │              │              │                   │
│         ▼              ▼              ▼                   │
│  ┌──────────┐  ┌─────────────────┐  ┌──────────┐        │
│  │Prometheus│  │ OTel Collector  │  │ Promtail │        │
│  │(scrapes  │  │ (routes traces  │  │(ships    │        │
│  │ metrics) │  │  to Tempo)      │  │ logs to  │        │
│  └────┬─────┘  └───────┬─────────┘  │ Loki)    │        │
│       │                │             └────┬─────┘        │
│       │                ▼                  ▼              │
│       │           ┌─────────┐        ┌─────────┐        │
│       │           │  Tempo  │        │  Loki   │        │
│       │           │(traces) │        │ (logs)  │        │
│       │           └────┬────┘        └────┬────┘        │
│       └────────────────┼─────────────────┘              │
│                        ▼                                 │
│                 ┌─────────────┐                          │
│                 │   Grafana   │  ← Single pane of glass  │
│                 │ (dashboards)│                          │
│                 └──────┬──────┘                          │
│                        │                                 │
│                 ┌──────────────┐                         │
│                 │ AlertManager │  ← Incident alerts      │
│                 └──────────────┘                         │
└──────────────────────────────────────────────────────────┘
```

---

## 📦 Tech Stack

| Component | Tool | Version | Role |
|---|---|---|---|
| **Metrics** | Prometheus | kube-prometheus-stack | Scrape & store time-series metrics |
| **Visualization** | Grafana | 13.0.1 | Dashboards, alerts, explore |
| **Logs** | Loki + Promtail | 2.x | Log aggregation & querying |
| **Traces** | Tempo | latest | Distributed trace backend |
| **Telemetry Hub** | OTel Collector | 0.153.0 | Receive & route all signals |
| **App SDK** | OpenTelemetry Python | 1.25.0 | Auto-instrument Flask |
| **Alerting** | AlertManager | v0.x | Route & group alerts |
| **App Framework** | Flask + Gunicorn | 3.x | Microservice under test |
| **Packaging** | Helm | 3.x | All deployments |
| **Container** | Docker | multi-stage | Secure minimal images |
| **Orchestration** | Kubernetes (Minikube) | 1.x | Local cluster |

---

## 📁 Project Structure

```
02-observability-platform/
│
├── 📄 README.md                         ← You are here
├── 📄 .gitignore
├── 🐳 Dockerfile                        # Multi-stage secure build
├── 🚀 deploy-observability.sh           # One-shot deployment automation
│
├── 📂 app/                              # Instrumented microservice
│   ├── main.py                          # Flask app + OTel + Prometheus
│   └── requirements.txt                 # Python deps (OTel SDK included)
│
├── 📂 helm/
│   └── product-catalog/                 # Helm chart for the app
│       ├── templates/
│       │   ├── deployment.yaml          # OTel env vars injected
│       │   ├── service.yaml             # Named port for scraping
│       │   ├── servicemonitor.yaml      # Prometheus auto-discovery
│       │   ├── configmap.yaml
│       │   └── secret.yaml
│       └── values.yaml
│
├── 📂 helm-values/                      # Platform configs
│   ├── kube-prometheus-stack-values.yaml  # Prometheus + Grafana + AlertManager
│   ├── loki-stack-values.yaml             # Log storage
│   ├── tempo-values.yaml                  # Trace backend
│   └── otel-collector-values.yaml         # OTLP receivers + exporters
│
├── 📂 kubernetes/
│   └── alertmanager-rules.yaml          # Custom PrometheusRule CRDs
│
└── 📂 dashboards/
    ├── system-resources.json            # Cluster: CPU, Memory, Pods
    └── product-catalog-dashboard.json   # App: requests, latency, errors
```

---

## 🚀 Deploy It Yourself

### Prerequisites

```bash
# Required tools
minikube version   # Local Kubernetes cluster
helm version       # Package manager
docker version     # Container build
kubectl version    # Cluster management
```

### One-Command Deploy

```bash
git clone https://github.com/humeshdeshmukh/devops-portfolio
cd 02-observability-platform

chmod +x deploy-observability.sh
./deploy-observability.sh
```

### Manual Step-by-Step

```bash
# 1. Start Minikube
minikube start --memory=4096 --cpus=4

# 2. Add Helm repos
helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm repo add grafana https://grafana.github.io/helm-charts
helm repo add open-telemetry https://open-telemetry.github.io/opentelemetry-helm-charts
helm repo update

# 3. Create observability namespace
kubectl create namespace observability

# 4. Deploy the full stack
helm install prometheus-operator prometheus-community/kube-prometheus-stack \
  -n observability -f helm-values/kube-prometheus-stack-values.yaml

helm install loki grafana/loki -n observability \
  -f helm-values/loki-stack-values.yaml

helm install tempo grafana/tempo -n observability \
  -f helm-values/tempo-values.yaml

helm install opentelemetry-collector open-telemetry/opentelemetry-collector \
  -n observability -f helm-values/otel-collector-values.yaml

# 5. Build and deploy the instrumented app
docker build -t product-catalog-otel:latest .
minikube image load product-catalog-otel:latest

helm install product-catalog ./helm/product-catalog \
  --set image.repository=product-catalog-otel \
  --set image.tag=latest \
  --set service.type=NodePort
```

---

## 🌐 Access the Platform

> Get your Minikube IP: `minikube ip`

| Service | URL | Credentials |
|---|---|---|
| 🟠 **Grafana** | `http://<minikube-ip>:32000` | `admin` / `admin` |
| 🐍 **Product Catalog API** | `http://<minikube-ip>:31868/` | — |
| ❤️ **Health Check** | `http://<minikube-ip>:31868/health` | — |
| 📈 **Raw Metrics** | `http://<minikube-ip>:31868/metrics` | — |
| 📦 **Products API** | `http://<minikube-ip>:31868/api/v1/products` | — |

---

## 📊 Grafana Dashboards

### System Resources Dashboard

Cluster-wide infrastructure health at a glance:

- **CPU** — usage % per namespace and node
- **Memory** — working set vs. limits
- **Pods** — count, restarts, OOMKilled events
- **Network** — ingress/egress bytes per pod

### Product Catalog Application Dashboard

Application-level SLO visibility:

- **Request Rate** — `http_requests_total` by endpoint and method
- **Error Rate** — 4xx/5xx breakdown with threshold lines
- **Latency** — p50 / p95 / p99 from histogram buckets
- **Throughput** — requests/sec live rate

---

## 🔭 Observability Signals in Action

### Metrics — PromQL

```promql
# Request rate per endpoint (5m window)
rate(http_requests_total[5m])

# 95th percentile latency
histogram_quantile(0.95, rate(http_request_duration_seconds_bucket[5m]))

# Error rate percentage
rate(http_requests_total{http_status=~"5.."}[5m])
  / rate(http_requests_total[5m]) * 100
```

### Logs — LogQL (Loki)

```logql
# All product-catalog logs
{namespace="default", app="product-catalog"}

# Only errors and warnings
{namespace="default", app="product-catalog"} |= "ERROR" or "WARNING"

# Parse JSON and filter by status code
{namespace="default", app="product-catalog"}
  | json | status >= 500
```

### Traces — Tempo

```
Service Name: product-catalog
Operations:   GET /api/v1/products
              GET /api/v1/products/{id}
              GET /health
```

---

## 🚨 Alerting Rules

| Alert Name | Condition | Severity | Action |
|---|---|---|---|
| `HighCPUUsage` | CPU > 80% sustained 5m | ⚠️ warning | Investigate noisy pods |
| `HighMemoryUsage` | Memory > 85% sustained 5m | ⚠️ warning | Check for memory leaks |
| `PodCrashLooping` | Restart rate > 0.1/min | 🔴 critical | Check pod logs immediately |
| `HighHTTPErrorRate` | 5xx > 5% of requests | ⚠️ warning | Check app & dependencies |
| `HighRequestLatency` | p95 latency > 500ms | ⚠️ warning | Profile slow endpoints |

---

## 🔧 Key Engineering Decisions

### Why OTel Collector as a hub?

Instead of sending traces directly from the app to Tempo, all telemetry goes through the **OTel Collector**. This means I can swap backends (Tempo → Jaeger → Zipkin) without touching any application code. That's the vendor-neutral, cloud-native way to do it.

### Why ServiceMonitor instead of static scrape configs?

The `ServiceMonitor` CRD is the Kubernetes-native way for Prometheus to **auto-discover** targets. When a new service is deployed with the right labels, Prometheus picks it up automatically — no config file edits, no restarts. This is how production SRE teams manage hundreds of services.

### Why multi-stage Docker builds?

- **Stage 1 (builder):** Installs all Python dependencies with build tools
- **Stage 2 (runner):** Copies only the compiled packages — no build tools in production
- **Result:** Smaller attack surface, smaller image, faster pulls

### Why versioned image tags instead of `latest`?

Using `latest` caused Kubernetes to not pull the new image (it cached the old one). By tagging with a timestamp (`20260605201034`), every deploy forces a fresh pull. In production you'd use git SHAs.

---

## 🐛 Troubleshooting Guide

<details>
<summary><b>OTel traces not appearing in Tempo</b></summary>

```bash
# Check OTel Collector is receiving spans
kubectl logs -n observability deployment/opentelemetry-collector | grep -i "span\|trace\|error"

# Verify the OTLP endpoint env var is set in the app pod
kubectl exec -n default <pod-name> -- env | grep OTEL

# Confirm Tempo is reachable from the collector
kubectl exec -n observability deployment/opentelemetry-collector -- \
  curl -s http://tempo.observability.svc.cluster.local:4317
```

</details>

<details>
<summary><b>Metrics not appearing in Prometheus</b></summary>

```bash
# Check ServiceMonitor exists in observability namespace
kubectl get servicemonitor -n observability | grep product-catalog

# Port-forward Prometheus and check targets page
kubectl port-forward -n observability svc/prometheus-operated 9090
# Visit: http://localhost:9090/targets → look for product-catalog
```

</details>

<details>
<summary><b>Grafana showing "datasource not found"</b></summary>

```bash
# List all configured datasources
curl -u admin:admin http://$(minikube ip):32000/api/datasources | python3 -m json.tool

# Verify Loki is reachable
kubectl exec -n observability deployment/opentelemetry-collector -- \
  curl -s http://loki.observability.svc.cluster.local:3100/ready
```

</details>

<details>
<summary><b>Grafana pod crash-looping</b></summary>

```bash
# Check crash reason (usually duplicate default datasource)
kubectl logs -n observability -l app.kubernetes.io/name=grafana -c grafana --previous

# Fix: ensure only one datasource has isDefault: true in helm-values/kube-prometheus-stack-values.yaml
```

</details>

---

## 📚 Skills Demonstrated

```
Observability Engineering
├── ✅ 3 Pillars: Metrics · Logs · Traces (full implementation)
├── ✅ OpenTelemetry SDK (Python auto-instrumentation)
├── ✅ PromQL (rate, histogram_quantile, recording rules)
├── ✅ LogQL (stream selectors, JSON parsing, filters)
└── ✅ Trace correlation (trace → logs → metrics linking)

Kubernetes & Platform Engineering
├── ✅ Helm chart authoring (templates, helpers, values)
├── ✅ ServiceMonitor & PrometheusRule CRDs
├── ✅ Multi-namespace deployments (default + observability)
├── ✅ NodePort & ClusterIP services
└── ✅ Rolling deployments with health checks

DevOps & SRE Practices
├── ✅ Alerting strategy (severity levels, routing)
├── ✅ Multi-stage Docker builds (security-hardened)
├── ✅ Infrastructure as Code (everything declarative)
├── ✅ Automated deployment scripting
└── ✅ Structured JSON logging (production standard)
```

---

## ➡️ Next: Project 3

> **[🛡️ Kubernetes Security Operations Center](../03-kubernetes-security-center/)**
>
> Protecting the cluster I've been building on. Project 3 adds **Trivy** for image vulnerability scanning, **Falco** for runtime threat detection (reverse shells, privilege escalation, crypto mining), and **OPA/Kyverno** for policy enforcement — all feeding into a **Security dashboard in the same Grafana** we set up here.

---

<div align="center">

**Built with ❤️ by Humesh Deshmukh**

*If this project helped you, please ⭐ the repo!*

[![GitHub followers](https://img.shields.io/github/followers/humeshdeshmukh?style=social)](https://github.com/humeshdeshmukh)

</div>
