# JSON Schemas for Kubernetes Custom Resources

## Supported CRDs
- Argo Events
- Argo Workflows
- cert-manager
- CloudNativePG
- External Secrets Operator
- Grafana Alloy
- Kafka Operator (by Strimzi)
- Kyverno (ClusterPolicy/Policy)
- Prometheus Operator (PodMonitor/ServiceMonitor)
- Redis Operator (by Opstree Solutions)
- Traefik
- Trident
- Tyk Operator

## Layout

Each schema is at `<group>/<kind>_<version>.json`, for example `cert-manager.io/certificate_v1.json`. This is the same layout as [CRDs-catalog](https://github.com/datreeio/CRDs-catalog).

The `standalone/` directory is deprecated. It contains a copy of every schema in the old flat layout, `<kind>-<first label of group>-<version>.json`. Use the group directories instead.

## Usage with Kubeconform
```
kubeconform -schema-location default -schema-location "https://raw.githubusercontent.com/topicusonderwijs/kubernetes-crds-json-schema/main/{{ .Group }}/{{ .ResourceKind }}_{{ .ResourceAPIVersion }}.json"
```

## Local Development

### Prerequisites

- [Docker](https://docs.docker.com/get-docker/) — runs the `openapi2jsonschema` converter
- [Go](https://go.dev/dl/) — used by scripts to fetch Trident resource CRDs
- [GitHub CLI (`gh`)](https://cli.github.com/) — fetches CRD assets from GitHub releases (must be authenticated)
- `make`, `bash`

### Build and run

Build the Docker image used by the schema generation:

```sh
docker build . --file Dockerfile --tag openapi2jsonschema:latest
```

Then generate the schemas:

```sh
make gen
```

This runs `build.sh`, which uses `gh` to download CRD manifests from the latest GitHub releases, `go` to fetch Trident resource CRDs, and the Docker image to convert everything to JSON Schema. The schemas are written to the group directories and copied to `standalone/`.

## More info
- [Kubernetes JSON Schemas](https://github.com/yannh/kubernetes-json-schema)
- [Kubeconform](https://github.com/yannh/kubeconform)
