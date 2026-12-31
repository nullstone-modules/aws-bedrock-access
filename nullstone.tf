terraform {
  required_providers {
    ns = {
      source = "nullstone-io/ns"
    }
    aws = {
      source  = "hashicorp/aws"
    }
  }
}

data "ns_workspace" "this" {}

resource "random_string" "resource_suffix" {
  length  = 5
  lower   = true
  upper   = false
  numeric = false
  special = false
}

locals {
  tags          = data.ns_workspace.this.aws_tags
  resource_name = "${data.ns_workspace.this.block_ref}-${random_string.resource_suffix.result}"
}
