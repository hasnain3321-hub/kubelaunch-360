# KubeLaunch 360 Architecture

```mermaid
flowchart TD
    A[Browser localhost:8096] --> B[kubectl Port Forward]
    B --> C[ClusterIP Service]
    C --> P1[Nginx Pod 1]
    C --> P2[Nginx Pod 2]
    C --> P3[Nginx Pod 3]
    D[Deployment] --> R[ReplicaSet]
    R --> P1
    R --> P2
    R --> P3
    E[ConfigMap] --> P1
    E --> P2
    E --> P3
```

## Recovery Workflow

1. A managed application pod is deleted.
2. The ReplicaSet detects the missing replica.
3. Kubernetes creates a replacement pod.
4. Readiness checks verify the replacement.
5. The desired replica count is restored.

## Version Management

Version 1 and Version 2 use separate ConfigMaps.
Deployment revisions allow rollback to the
previous application configuration.

## Limitations

Port forwarding selects a backing pod and is
not a load-balancing benchmark.

Node failure recovery and zero-downtime
availability have not been tested.
