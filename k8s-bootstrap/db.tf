resource "helm_release" "cloudnativepg" {
  depends_on       = [helm_release.cert_manager]
  count            = var.deploy_cnpg ? 1 : 0
  name             = "cloudnativepg"
  repository       = "https://cloudnative-pg.github.io/charts"
  chart            = "cloudnative-pg"
  namespace        = "cloudnative-pg"
  create_namespace = true
  wait             = true
  timeout          = 600
}

resource "helm_release" "cnpg_plugin_barman_cloud" {
  count            = var.deploy_cnpg ? 1 : 0
  name             = "plugin-barman-cloud"
  namespace        = helm_release.cloudnativepg[0].namespace
  create_namespace = false
  repository       = "https://cloudnative-pg.github.io/charts"
  chart            = "plugin-barman-cloud"
  wait             = true
  wait_for_jobs    = true
  timeout          = 600
}

resource "helm_release" "percona_psql" {
  count            = var.deploy_percona_psql ? 1 : 0
  name             = "percona-postgresql-operator"
  repository       = "https://percona.github.io/percona-helm-charts/"
  chart            = "pg-operator"
  namespace        = "percona-postgresql-operator"
  create_namespace = true
  wait             = true
  timeout          = 600

  values = [yamlencode({
      watchAllNamespaces = true
    })]
}