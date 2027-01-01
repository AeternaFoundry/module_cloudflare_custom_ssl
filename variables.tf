variable "custom_ssls" {
  description = <<EOT
Map of custom_ssls, attributes below
Required:
    - certificate
    - zone_id
Optional:
    - bundle_method
    - custom_csr_id
    - deploy
    - geo_restrictions
    - policy
    - private_key
    - type
EOT

  type = map(object({
    certificate   = string
    zone_id       = string
    bundle_method = optional(string)
    custom_csr_id = optional(string)
    deploy        = optional(string)
    geo_restrictions = optional(object({
      label = optional(string)
    }))
    policy      = optional(string)
    private_key = optional(string)
    type        = optional(string)
  }))
}

