#!/usr/bin/env bash

# Despliegue del stack de observabilidad de Tero
source "$(dirname "$0")/lib.sh"

# Configuracion de acceso a EKS
kubeconfig

NS=observability

# Verificacion del namespace creado por Terraform
kubectl get namespace "$NS"

# Creacion o actualizacion del Secret de Grafana
if [[ -n "${GRAFANA_ADMIN_PASSWORD:-}" ]]; then
  kubectl -n "$NS" create secret generic grafana-admin \
    --from-literal=password="$GRAFANA_ADMIN_PASSWORD" \
    --dry-run=client -o yaml | kubectl apply -f -

elif ! kubectl -n "$NS" get secret grafana-admin >/dev/null 2>&1; then
  kubectl -n "$NS" create secret generic grafana-admin \
    --from-literal=password="$(openssl rand -hex 18)"

  echo "Contraseña de Grafana generada."
fi

# Despliegue del stack de observabilidad
kubectl kustomize "$ROOT_DIR/k8s/observability" \
  | kubectl apply -f -

# Reinicio de Grafana para actualizar el Secret
kubectl -n "$NS" rollout restart deploy/grafana >/dev/null

# Verificacion de los deployments
for d in prometheus alertmanager loki grafana kube-state-metrics; do
  kubectl -n "$NS" rollout status "deploy/$d" --timeout=5m
done

# Verificacion de los DaemonSets
for d in alloy node-exporter; do
  kubectl -n "$NS" rollout status "daemonset/$d" --timeout=5m
done

echo "Stack de observabilidad de Tero desplegado correctamente."