# KubeLaunch 360

A hands-on Kubernetes container orchestration
project built as part of my DevOps learning journey.

## Technology Stack

- Linux / Ubuntu WSL2
- Docker
- Kubernetes
- Minikube
- kubectl
- Nginx
- Bash
- YAML

## Features

- Dedicated Kubernetes namespace
- Three application replicas
- ClusterIP service
- ConfigMap-based website configuration
- CPU and memory resource limits
- Readiness and liveness probes
- Manual scaling from 3 to 5 replicas
- Automatic pod replacement
- Rolling updates
- Deployment rollback
- Automated health verification

## Architecture

Browser -> kubectl port-forward -> Service -> Pod

The Deployment manages three Nginx application
replicas inside a dedicated namespace.

## Start Cluster

    minikube start -p kubelaunch --driver=docker --cpus=2 --memory=2048

## Deploy Application

    kubectl --context=kubelaunch apply -f k8s/namespace.yaml
    kubectl --context=kubelaunch apply -f k8s/configmap.yaml
    kubectl --context=kubelaunch apply -f k8s/deployment.yaml
    kubectl --context=kubelaunch apply -f k8s/service.yaml

## Health Verification

    ./scripts/health-check.sh

## Access Application

    kubectl --context=kubelaunch -n kubelaunch port-forward service/kubelaunch-service 8096:80

Open http://localhost:8096

## Stop Cluster

    minikube stop -p kubelaunch

## Environment

Local single-node learning environment.
Not a production high-availability cluster.

## Author

DevOps Engineering Portfolio Project
