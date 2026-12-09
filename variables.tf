variable "servicebus_namespace_authorization_rules" {
  description = <<EOT
Map of servicebus_namespace_authorization_rules, attributes below
Required:
    - name
    - namespace_id
Optional:
    - listen
    - manage
    - send
    - timeouts (block):
        - create (optional)
        - delete (optional)
        - read (optional)
        - update (optional)
EOT

  type = map(object({
    name         = string
    namespace_id = string
    listen       = optional(bool)
    manage       = optional(bool)
    send         = optional(bool)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
      read   = optional(string)
      update = optional(string)
    }))
  }))
}

