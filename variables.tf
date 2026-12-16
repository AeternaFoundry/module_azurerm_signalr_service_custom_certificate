variable "signalr_service_custom_certificates" {
  description = <<EOT
Map of signalr_service_custom_certificates, attributes below
Required:
    - custom_certificate_id
    - name
    - signalr_service_id
Optional:
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
EOT

  type = map(object({
    custom_certificate_id = string
    name                  = string
    signalr_service_id    = string
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.signalr_service_custom_certificates : (
        length(v.name) > 0
      )
    ])
    error_message = "must not be empty"
  }
  validation {
    condition = alltrue([
      for k, v in var.signalr_service_custom_certificates : (
        can(regex("^(/[^/]+/[^/]+)+$", v.signalr_service_id))
      )
    ])
    error_message = "must be a valid Azure resource ID"
  }
  # Note: 2 additional provider-side validators are enforced at apply time but not mirrored as validation{} blocks here (bespoke or non-mechanically-translatable).
}

