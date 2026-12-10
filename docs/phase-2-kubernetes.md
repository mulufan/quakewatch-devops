# Phase 2 - Kubernetes

## Implementation

Deployed the QuakeWatch application on a local Kubernetes cluster using Docker Desktop.

- Created a dedicated namespace and tested a standalone Pod.
- Created a Deployment with two replicas.
- Exposed the application using a LoadBalancer Service.
- Configured Liveness and Readiness Probes.
- Defined CPU and memory requests and limits.
- Configured Horizontal Pod Autoscaling (HPA).
- Created a CronJob for periodic health checks.
- Added a ConfigMap and a sample Secret.

## Cluster Setup

Enabled Kubernetes in Docker Desktop with two nodes.

```bash
kubectl config current-context
kubectl get nodes
```

## Metrics Server

Installed Metrics Server to support resource monitoring and autoscaling.

```bash
kubectl apply -f https://github.com/kubernetes-sigs/metrics-server/releases/download/v0.9.1/components.yaml
```

For the local Docker Desktop cluster, added `--kubelet-insecure-tls`
to the Metrics Server Deployment arguments to resolve certificate
validation errors. This configuration is intended for local development only.

```bash
kubectl top nodes
```

## Deployment

```bash
kubectl apply -f k8s/namespace.yaml
kubectl apply -f k8s/configmap.yaml
kubectl apply -f k8s/secret.yaml
kubectl apply -f k8s/deployment.yaml
kubectl apply -f k8s/service.yaml
kubectl apply -f k8s/hpa.yaml
kubectl apply -f k8s/cronjob.yaml
```

The application is available at http://localhost:5000.

## Health Probes

Configured Liveness and Readiness Probes using the `/health` endpoint.

Both probes were tested by temporarily changing the endpoint to an
invalid path and verifying Kubernetes' response.

## Horizontal Pod Autoscaling

Configured HPA with a minimum of 2 replicas, a maximum of 5,
and a target CPU utilization of 70%.

Validated autoscaling by generating HTTP requests from inside
the cluster. The number of replicas increased from 2 to 5.

![HPA Scale Up](images/phase-2/hpa-scale-up.png)

## CronJob

Configured a CronJob to check application availability from inside
the cluster every 5 minutes.

![CronJob Execution](images/phase-2/cronjob.png)

![Health Check Result](images/phase-2/cronjob-health-check.png)

## Configuration and Secrets

The ConfigMap stores the health check URL used by the CronJob.

The Secret is provided for demonstration purposes only, as
the application currently does not require credentials.

## Cleanup

To remove the application and its Kubernetes resources:

```bash
kubectl delete namespace quakewatch
```
