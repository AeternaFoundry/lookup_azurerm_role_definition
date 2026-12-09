variable "role_definition_lookup" {
  description = <<EOT
Map of role_definition_lookup, attributes below
Optional:
    - name
    - role_definition_id
    - scope
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    name               = optional(string)
    role_definition_id = optional(string)
    scope              = optional(string)
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.role_definition_lookup : (
        v.name == null || (length(v.name) > 0)
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.role_definition_lookup : (
        v.role_definition_id == null || (can(regex("^[0-9a-fA-F]{8}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{4}-[0-9a-fA-F]{12}$", v.role_definition_id)))
      )
    ])
    error_message = "must be a valid UUID"
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

