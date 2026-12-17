data "azurerm_key_vault" "kv_common" {
  name                = "${local.product}-kv-common"
  resource_group_name = "${local.product}-rg-common"
}

data "azurerm_key_vault" "auth" {
  name                = "${local.short_project_itn}-kv-01"
  resource_group_name = "${local.short_project_itn}-main-rg-01"
}

ephemeral "random_bytes" "sm_int_oi_api_key_for_sm_legacy" {
  length = 32
}

resource "azurerm_key_vault_secret" "sm_int_oi_api_key_for_sm_legacy" {
  name         = "session-manager-sm-int-oi-api-key"
  key_vault_id = data.azurerm_key_vault.auth.id

  value_wo         = replace(replace(ephemeral.random_bytes.sm_int_oi_api_key_for_sm_legacy.base64, "+", "-"), "/", "_")
  value_wo_version = 1

  tags = var.tags
}
