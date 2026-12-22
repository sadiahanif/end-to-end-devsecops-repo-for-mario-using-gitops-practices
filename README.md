# Docker Super Mario Project Modified for Learning GitOps Practice in DevSecOps pipeline
Infinite Mario in HTML5 JavaScript - using Canvas
testing changes test2
 and Audio elements

## CI and AKS deployment

The GitHub Actions workflow runs a SonarQube scan and quality gate, builds the
Docker image, fails on fixable HIGH/CRITICAL Trivy findings, then pushes the
scanned image to Docker Hub. Unfixed vulnerabilities are ignored. It updates
the Kustomize image tag to the commit SHA; Argo CD can then sync that immutable
image to AKS.

Add these repository secrets in GitHub Actions:

- `SONAR_HOST_URL`: URL of your SonarQube server.
- `SONAR_TOKEN`: SonarQube analysis token.
- `DOCKERHUB_USERNAME`: Docker Hub username.
- `DOCKERHUB_TOKEN`: Docker Hub access token with permission to push images.

The workflow needs repository `contents: write` permission to commit the
updated image tag. Ensure repository or organization Actions settings and
branch protection rules allow that workflow commit.

Install Argo CD in the AKS cluster, replace `OWNER/REPOSITORY` in
`argocd/supermario-application.yaml` with this repository's GitHub path, then
apply the Application:

```sh
kubectl apply -n argocd -f argocd/supermario-application.yaml
```

The workflow commits each successfully scanned image's SHA to
`k8s/kustomization.yaml`. Argo CD watches the `main` branch and deploys that tag.
The Kubernetes Service uses `LoadBalancer`; configure AKS networking and access
controls to suit your environment.




