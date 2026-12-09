variable "observabilityadmin_telemetry_evaluations" {
  description = <<EOT
Map of observabilityadmin_telemetry_evaluations, attributes below
Optional:
    - region
    - timeouts (block):
        - create (optional)
        - delete (optional)
EOT

  type = map(object({
    region = optional(string)
    timeouts = optional(object({
      create = optional(string)
      delete = optional(string)
    }))
  }))
}

