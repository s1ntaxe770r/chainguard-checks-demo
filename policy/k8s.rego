package main

import rego.v1

workload_kinds := {"Deployment", "StatefulSet", "DaemonSet", "Job"}

pod_spec := input.spec.template.spec if workload_kinds[input.kind]

pod_spec := input.spec.jobTemplate.spec.template.spec if input.kind == "CronJob"

deny contains msg if {
	some c in pod_spec.containers
	not c.resources.limits
	msg := sprintf("%s/%s: container %q has no resource limits", [input.kind, input.metadata.name, c.name])
}

deny contains msg if {
	some c in pod_spec.containers
	not contains(c.image, ":")
	msg := sprintf("%s/%s: container %q image %q has no tag", [input.kind, input.metadata.name, c.name, c.image])
}

deny contains msg if {
	some c in pod_spec.containers
	endswith(c.image, ":latest")
	msg := sprintf("%s/%s: container %q uses the :latest tag", [input.kind, input.metadata.name, c.name])
}

deny contains msg if {
	pod_spec
	not pod_spec.securityContext.runAsNonRoot
	msg := sprintf("%s/%s: pod must set securityContext.runAsNonRoot", [input.kind, input.metadata.name])
}

allowed_registries := ["cgr.dev/chainguard/", "ghcr.io/everythingdevops/"]

deny contains msg if {
	some c in pod_spec.containers
	not trusted(c.image)
	msg := sprintf("%s/%s: image %q is not from a trusted registry (cgr.dev/chainguard, ghcr.io/everythingdevops)", [input.kind, input.metadata.name, c.image])
}

trusted(image) if {
	some prefix in allowed_registries
	startswith(image, prefix)
}
