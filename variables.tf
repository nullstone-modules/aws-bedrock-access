variable "app_metadata" {
  description = <<EOF
Nullstone automatically injects metadata from the app module into this module through this variable.
This variable is a reserved variable for capabilities.
EOF

  type    = map(string)
  default = {}
}

variable "enable_mantle_access" {
  description = <<EOF
Attaches the AWS managed policy `AmazonBedrockMantleInferenceAccess` to the app role.
This grants inference on Bedrock Mantle (`bedrock-mantle`), web search, and Marketplace subscribe for third-party models.
EOF

  type    = bool
  default = false
}

locals {
  role_name = var.app_metadata["role_name"]
}
