variable "monitor_data_collection_rule_associations" {
  description = <<EOT
Map of monitor_data_collection_rule_associations, attributes below
Required:
    - target_resource_id
Optional:
    - data_collection_endpoint_id
    - data_collection_rule_id
    - description
    - name
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    target_resource_id          = string
    data_collection_endpoint_id = optional(string)
    data_collection_rule_id     = optional(string)
    description                 = optional(string)
    name                        = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.monitor_data_collection_rule_associations : (
        v.name == null || (length(v.name) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  # Note: 6 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

