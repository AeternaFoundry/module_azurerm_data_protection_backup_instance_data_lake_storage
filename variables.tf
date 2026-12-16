variable "data_protection_backup_instance_data_lake_storages" {
  description = <<EOT
Map of data_protection_backup_instance_data_lake_storages, attributes below
Required:
    - backup_policy_data_lake_storage_id
    - data_protection_backup_vault_id
    - location
    - name
    - storage_account_id
    - storage_container_names
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    backup_policy_data_lake_storage_id = string
    data_protection_backup_vault_id    = string
    location                           = string
    name                               = string
    storage_account_id                 = string
    storage_container_names            = set(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.data_protection_backup_instance_data_lake_storages : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_protection_backup_instance_data_lake_storages : (
        length(trimspace(v.location)) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.data_protection_backup_instance_data_lake_storages : (
        alltrue([for x in v.storage_container_names : (length(x) >= 3 && length(x) <= 63) && (can(regex("^[0-9a-z][0-9a-z-]*$", x)))])
      )
    ])
    error_message = "all of: must be between 3 and 63 characters; only lowercase alphanumeric characters and hyphens are allowed, and the value must not start with a hyphen"
  }
  # Note: 6 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

