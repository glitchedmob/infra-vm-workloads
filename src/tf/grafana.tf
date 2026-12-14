ephemeral "random_password" "grafana_admin_password" {
  length  = 40
  special = false
}

resource "aws_ssm_parameter" "grafana_admin_password" {
  name             = "/vm-workloads/lz/infra-vm-workloads/grafana/admin-password"
  type             = "SecureString"
  value_wo         = ephemeral.random_password.grafana_admin_password.result
  value_wo_version = 1

  lifecycle {
    prevent_destroy = true
  }
}
