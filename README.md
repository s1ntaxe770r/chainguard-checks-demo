# chainguard-checks-demo

A small Go service with Kubernetes manifests, used to follow an agent-generated pull request through CI on [Chainguard Checks](https://www.chainguard.dev/products/checks).

- `.chainguard/ci.yaml` defines the checks: `vet`, `test` and `k8s-policy` (conftest with the Rego policy in `policy/`).
- `.github/workflows/ci.yaml` runs the same three checks on GitHub-hosted runners for comparison.

