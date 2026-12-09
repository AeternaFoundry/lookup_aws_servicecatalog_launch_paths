variable "servicecatalog_launch_paths_lookup" {
  description = <<EOT
Map of servicecatalog_launch_paths_lookup, attributes below
Required:
    - product_id
Optional:
    - accept_language
    - region
    - timeouts (block):
        - read (optional)
EOT

  type = map(object({
    product_id      = string
    accept_language = optional(string)
    region          = optional(string)
    timeouts = optional(object({
      read = optional(string)
    }))
  }))
  validation {
    condition = alltrue([
      for k, v in var.servicecatalog_launch_paths_lookup : (
        v.accept_language == null || (contains(["en", "jp", "zh"], v.accept_language))
      )
    ])
    error_message = "must be one of: \"en\", \"jp\", \"zh\""
  }
}

