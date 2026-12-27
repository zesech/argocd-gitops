# argocd-gitops

## Nginx application

Apply `applications/nginx-application.yaml` to the cluster's Argo CD namespace to
create the Argo CD Application. Argo CD then installs the Helm chart in
`applications/nginx`, including the nginx Deployment, Service, and Tekton
Pipeline.

To validate the chart with Tekton, apply
`applications/nginx/pipeline-run.yaml` after the Application has synced and
Tekton is installed. The Pipeline clones this repository and runs `helm lint`
and `helm template` against the chart. The PipelineRun is a manual example and
is not installed by the Helm chart.
argocd-gitops
