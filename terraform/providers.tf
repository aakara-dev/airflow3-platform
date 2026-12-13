provider "azurerm" {
  features {
    key_vault {
      purge_soft_deleted_secrets_on_destroy = false
      recover_soft_deleted_secrets = true
    }
  }
  storage_use_azuread = true
}

provider "postgresql" {
  host = data.azurem_postgressql_flexible_server.this.fqdn
  port = 5432
  database = "postgres"
  username = var.postgres_admin_username
  password = var.postgres_admin_password
  sslmode = "require"
  superuser = false
  connect_timeout = 15
}