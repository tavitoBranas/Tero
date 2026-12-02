#!/usr/bin/env bash

# Funciones y variables comunes del proyecto Tero
set -euo pipefail

PROJECT="${PROJECT:-tero}"
AWS_REGION="${AWS_REGION:-us-east-1}"
CLUSTER_NAME="${CLUSTER_NAME:-tero-eks}"
ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"

export AWS_REGION AWS_DEFAULT_REGION="$AWS_REGION"

# Configuracion de acceso al cluster EKS
kubeconfig() {
  aws eks update-kubeconfig \
    --name "$CLUSTER_NAME" \
    --region "$AWS_REGION" >/dev/null
}