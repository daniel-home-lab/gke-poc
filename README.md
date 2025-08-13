There are few requirements to set up the environment for this project:
1. **cert-manager**
   Install cert-manager in the cluster:
    ```bash
    helm install \
    cert-manager oci://quay.io/jetstack/charts/cert-manager \
    --version v1.18.2 \
    --namespace cert-manager \
    --create-namespace \
    --set crds.enabled=true
    ```
2. **sealed-secrets**
   Install sealed-secrets in the cluster:
    ```bash
    helm repo add bitnami https://charts.bitnami.com/bitnami
    helm install \
    sealed-secrets bitnami/sealed-secrets \
    --version 2.5.17 \
    --namespace kube-system \
    --create-namespace \
    --set fullnameOverride=sealed-secrets-controller
    ```
3. **ingress-nginx**
   Install ingress-nginx in the cluster (values file is provided in the repository):
    ```bash
    helm repo add ingress-nginx https://kubernetes.github.io/ingress-nginx
    helm upgrade --install \
    ingress-nginx ingress-nginx/ingress-nginx \
    --namespace ingress-nginx \
    --version 4.12.1 \
    --create-namespace -f apps/ingress/helm/values.yml
    ```
4. **ArgoCD**
   Install ArgoCD in the cluster (values file is provided in the repository):
    ```bash
    helm repo add argo https://argoproj.github.io/argo-helm
    helm upgrade --install \
    argo argo/argo-cd \
    --namespace argocd \
    --version 7.7.10 \
    --create-namespace -f apps/argocd/helm/values.yml
    ```