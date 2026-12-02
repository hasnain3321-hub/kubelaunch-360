#!/usr/bin/env bash

set -euo pipefail

K=(kubectl --context=kubelaunch -n kubelaunch)

echo "[1/5] Checking Kubernetes node"

kubectl --context=kubelaunch wait \
--for=condition=Ready node/kubelaunch \
--timeout=60s

echo "[2/5] Checking deployment"

"${K[@]}" rollout status \
deployment/kubelaunch-web --timeout=120s

echo "[3/5] Checking replicas"

"${K[@]}" get deployment kubelaunch-web -o json |
python3 -c '
import json,sys
d=json.load(sys.stdin)
assert d["spec"]["replicas"] == 3
assert d["status"].get("readyReplicas",0) == 3
print("PASS: 3/3 replicas ready")
'

echo "[4/5] Checking service endpoints"

"${K[@]}" get endpointslices \
-l kubernetes.io/service-name=kubelaunch-service \
-o json |
python3 -c '
import json,sys
d=json.load(sys.stdin)
ready=[e for s in d["items"]
for e in s["endpoints"]
if e.get("conditions",{}).get("ready") is True]
assert len(ready)==3
print("PASS: 3 ready endpoints")
'

echo "[5/5] Checking application version"

PODS=$("${K[@]}" get pods \
-l app=kubelaunch-web -o json |
python3 -c '
import json,sys
pods=json.load(sys.stdin)["items"]
active=[p for p in pods if not p["metadata"].get("deletionTimestamp")]
assert len(active)==3
for p in active:
    print(p["metadata"]["name"])
')

while read -r POD
do
    "${K[@]}" exec "$POD" -- \
    wget -qO- http://127.0.0.1/ |
    grep -q "Version 1.0"

    echo "PASS: $POD"

done <<< "$PODS"

echo "ALL 5 HEALTH CHECKS PASSED"
