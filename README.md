# chainguard-checks-demo

A small Go service with Kubernetes manifests, used to follow an agent-generated pull request through CI on [Chainguard Checks](https://www.chainguard.dev/products/checks).

- `.chainguard/ci.yaml` defines the checks: `vet`, `test`, `manifests` (kubeconform) and `k8s-policy` (kube-linter).
- `.github/workflows/ci.yaml` runs the same four checks on GitHub-hosted runners for comparison.
