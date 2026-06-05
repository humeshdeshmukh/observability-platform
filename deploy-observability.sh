#!/usr/bin/env bash

# ==============================================================================
# Production Monitoring & Observability Platform Deployment Script
# ==============================================================================

set -e

# Terminal Colors
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
BLUE='\033[0;34m'
CYAN='\033[0;36m'
NC='\033[0m' # No Color

echo -e "${CYAN}======================================================================${NC}"
echo -e "${CYAN}       DEPLOYING OBSERVABILITY PLATFORM & APPLICATION                 ${NC}"
echo -e "${CYAN}======================================================================${NC}"

# Define script and project directory
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
cd "${SCRIPT_DIR}"

# Helper function to print headers
print_step() {
    echo -e "\n${BLUE}>>> [STEP] $1...${NC}"
}

# ------------------------------------------------------------------------------
# STEP 1: Create Namespace
# ------------------------------------------------------------------------------
print_step "1/9: Creating observability Namespace"
kubectl create namespace observability --dry-run=client -o yaml | kubectl apply -f -
echo -e "${GREEN}[OK] Namespace 'observability' is ready.${NC}"

# ------------------------------------------------------------------------------
# STEP 2: Configure Helm Repos
# ------------------------------------------------------------------------------
print_step "2/9: Adding and updating Helm Chart Repositories"
helm repo add prometheus-community https://prometheus-community.github.io/helm-charts
helm repo add grafana https://grafana.github.io/helm-charts
helm repo add open-telemetry https://open-telemetry.github.io/opentelemetry-helm-charts
helm repo update
echo -e "${GREEN}[OK] Helm repositories updated successfully.${NC}"

# ------------------------------------------------------------------------------
# STEP 3: Deploy Tempo (Traces Storage)
# ------------------------------------------------------------------------------
print_step "3/9: Installing Grafana Tempo (Distributed Tracing storage)"
helm upgrade --install tempo grafana/tempo \
    --namespace observability \
    -f helm-values/tempo-values.yaml \
    --wait
echo -e "${GREEN}[OK] Tempo deployed successfully.${NC}"

# ------------------------------------------------------------------------------
# STEP 4: Deploy Loki Stack (Logs Storage + Promtail Log Scraper)
# ------------------------------------------------------------------------------
print_step "4/9: Installing Loki Stack (Log Storage & Node log tailing)"
helm upgrade --install loki grafana/loki-stack \
    --namespace observability \
    -f helm-values/loki-stack-values.yaml \
    --wait
echo -e "${GREEN}[OK] Loki stack deployed successfully.${NC}"

# ------------------------------------------------------------------------------
# STEP 5: Deploy OpenTelemetry Collector
# ------------------------------------------------------------------------------
print_step "5/9: Installing OpenTelemetry Collector"
helm upgrade --install opentelemetry-collector open-telemetry/opentelemetry-collector \
    --namespace observability \
    -f helm-values/otel-collector-values.yaml \
    --wait
echo -e "${GREEN}[OK] OpenTelemetry Collector deployed successfully.${NC}"

# ------------------------------------------------------------------------------
# STEP 6: Deploy Kube-Prometheus-Stack (Prometheus, Grafana, Alertmanager)
# ------------------------------------------------------------------------------
print_step "6/9: Installing Kube-Prometheus-Stack (Prometheus + Grafana + AlertManager)"
helm upgrade --install prometheus-operator prometheus-community/kube-prometheus-stack \
    --namespace observability \
    -f helm-values/kube-prometheus-stack-values.yaml \
    --wait
echo -e "${GREEN}[OK] Kube-Prometheus-Stack deployed successfully.${NC}"

# ------------------------------------------------------------------------------
# STEP 7: Apply Custom Monitors & Rules
# ------------------------------------------------------------------------------
print_step "7/9: Registering Custom ServiceMonitors & Alert Rules"
kubectl apply -f kubernetes/otel-collector-service-monitor.yaml -n observability
kubectl apply -f kubernetes/alertmanager-rules.yaml -n observability
echo -e "${GREEN}[OK] ServiceMonitors and AlertRules applied successfully.${NC}"

# ------------------------------------------------------------------------------
# STEP 8: Provision Grafana Dashboards
# ------------------------------------------------------------------------------
print_step "8/9: Provisioning Custom Grafana Dashboards"
# Deploy System Resources Dashboard
kubectl create configmap system-resources-dashboard \
    --from-file=system-resources.json=dashboards/system-resources.json \
    --namespace observability --dry-run=client -o yaml | kubectl apply -f -
kubectl label configmap system-resources-dashboard grafana_dashboard="1" --namespace observability --overwrite

# Deploy Product Catalog Dashboard
kubectl create configmap product-catalog-dashboard \
    --from-file=product-catalog-dashboard.json=dashboards/product-catalog-dashboard.json \
    --namespace observability --dry-run=client -o yaml | kubectl apply -f -
kubectl label configmap product-catalog-dashboard grafana_dashboard="1" --namespace observability --overwrite

echo -e "${GREEN}[OK] Dashboards provisioned into Grafana dashboard sidecar.${NC}"

# ------------------------------------------------------------------------------
# STEP 9: Build & Deploy Instrumented Application (Isolated)
# ------------------------------------------------------------------------------
print_step "9/9: Building and deploying instrumented Application"

echo -e "${YELLOW}Building Docker Image 'product-catalog-otel:latest'...${NC}"
docker build -t product-catalog-otel:latest .

echo -e "${YELLOW}Loading Docker Image into Minikube cluster...${NC}"
minikube image load product-catalog-otel:latest

echo -e "${YELLOW}Upgrading application deployment via Helm...${NC}"
helm upgrade --install product-catalog ./helm/product-catalog \
    --namespace default \
    --set image.repository=product-catalog-otel \
    --set image.tag=latest \
    --set service.type=NodePort \
    --wait

echo -e "${YELLOW}Verifying Rollout Status...${NC}"
kubectl rollout status deployment/product-catalog --namespace default --timeout=60s

APP_URL=$(minikube service product-catalog --url --namespace default | head -n 1)
echo -e "${GREEN}[OK] Instrumented product-catalog application is running!${NC}"
echo -e "${GREEN}Application URL: ${APP_URL}${NC}"

# ------------------------------------------------------------------------------
# DEPLOYMENT SUMMARY & DIAGNOSTICS
# ------------------------------------------------------------------------------
echo -e "\n${GREEN}======================================================================${NC}"
echo -e "${GREEN}      OBSERVABILITY PLATFORM DEPLOYMENT COMPLETED SUCCESSFULLY         ${NC}"
echo -e "${GREEN}======================================================================${NC}"

echo -e "\n${YELLOW}Service Endpoints & Access Commands:${NC}"
echo -e "----------------------------------------------------------------------"
echo -e "${CYAN}1. Grafana (Visualizations)${NC}"
echo -e "   - Access Port: 32000 (NodePort)"
echo -e "   - URL: http://$(minikube ip):32000"
echo -e "   - User: admin / Pass: admin"
echo -e "   - Or run: kubectl port-forward svc/prometheus-operator-grafana 8080:80 -n observability (then visit http://localhost:8080)"

echo -e "\n${CYAN}2. Prometheus Console (Raw Metrics)${NC}"
echo -e "   - Run: kubectl port-forward svc/prometheus-operator-kube-p-prometheus 9090:9090 -n observability (then visit http://localhost:9090)"

echo -e "\n${CYAN}3. Alertmanager (Notification Hub)${NC}"
echo -e "   - Run: kubectl port-forward svc/prometheus-operator-kube-p-alertmanager 9093:9093 -n observability (then visit http://localhost:9093)"

echo -e "\n${CYAN}4. Generate Test Load & Telemetry:${NC}"
echo -e "   - Run: curl -i ${APP_URL}/api/v1/products"
echo -e "   - Run: curl -i ${APP_URL}/health"
echo -e "   - Run: curl -i ${APP_URL}/metrics"
echo -e "----------------------------------------------------------------------\n"
