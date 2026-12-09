variable "api_management_openid_connect_providers" {
  description = <<EOT
Map of api_management_openid_connect_providers, attributes below
Required:
    - api_management_name
    - client_id (or both of the two fields below)
    - client_id_key_vault_id (with client_id_key_vault_secret_name, reads client_id from Key Vault instead)
    - client_id_key_vault_secret_name (with client_id_key_vault_id, reads client_id from Key Vault instead)
    - client_secret (or both of the two fields below)
    - client_secret_key_vault_id (with client_secret_key_vault_secret_name, reads client_secret from Key Vault instead)
    - client_secret_key_vault_secret_name (with client_secret_key_vault_id, reads client_secret from Key Vault instead)
    - display_name
    - metadata_endpoint
    - name
    - resource_group_name
Optional:
    - description
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    api_management_name                 = string
    client_id                           = optional(string)
    client_id_key_vault_id              = optional(string)
    client_id_key_vault_secret_name     = optional(string)
    client_secret                       = optional(string)
    client_secret_key_vault_id          = optional(string)
    client_secret_key_vault_secret_name = optional(string)
    display_name                        = string
    metadata_endpoint                   = string
    name                                = string
    resource_group_name                 = string
    description                         = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.api_management_openid_connect_providers : (
        v.client_id != null || (v.client_id_key_vault_id != null && v.client_id_key_vault_secret_name != null)
      )
    ])
    error_message = "must set client_id, or both client_id_key_vault_id and client_id_key_vault_secret_name"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_openid_connect_providers : (
        v.client_secret != null || (v.client_secret_key_vault_id != null && v.client_secret_key_vault_secret_name != null)
      )
    ])
    error_message = "must set client_secret, or both client_secret_key_vault_id and client_secret_key_vault_secret_name"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_openid_connect_providers : (
        can(regex("^[a-zA-Z0-9]([a-zA-Z0-9-_]{0,78}[a-zA-Z0-9])?$", v.name))
      )
    ])
    error_message = "[from validate.ApiManagementChildName: must match ^[a-zA-Z0-9]([a-zA-Z0-9-_]{0,78}[a-zA-Z0-9])?$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_openid_connect_providers : (
        length(v.resource_group_name) <= 90
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) > 90]"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_openid_connect_providers : (
        !endswith(v.resource_group_name, ".")
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must not end with \".\"]"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_openid_connect_providers : (
        length(v.resource_group_name) != 0
      )
    ])
    error_message = "[from resourcegroups.ValidateName: invalid when len(value) == 0]"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_openid_connect_providers : (
        can(regex("^[-\\w._()]+$", v.resource_group_name))
      )
    ])
    error_message = "[from resourcegroups.ValidateName: must match ^[-\\w._()]+$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_openid_connect_providers : (
        can(regex("^[0-9a-zA-Z-]{1,50}$", v.api_management_name))
      )
    ])
    error_message = "[from validate.ApiManagementServiceName: must match ^[0-9a-zA-Z-]{1,50}$]"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_openid_connect_providers : (
        v.client_id == null || (length(v.client_id) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_openid_connect_providers : (
        v.client_secret == null || (length(v.client_secret) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_openid_connect_providers : (
        length(v.display_name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.api_management_openid_connect_providers : (
        length(v.metadata_endpoint) > 0
      )
    ])
    error_message = "must not be empty"
  }
}

