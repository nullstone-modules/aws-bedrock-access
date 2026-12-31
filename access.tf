resource "aws_iam_policy" "bedrock" {
  name   = "${local.resource_name}-bedrock"
  policy = data.aws_iam_policy_document.bedrock.json
  tags   = local.tags
}

data "aws_iam_policy_document" "bedrock" {
  statement {
    sid       = "EnableBedrockUsage"
    effect    = "Allow"
    resources = ["*"]

    actions = [
      "bedrock:InvokeModel*",
      "bedrock:ListFoundationModels",
      "bedrock:GetModel",
      "bedrock:GetFoundationModelAvailability",
    ]
  }
}

resource "aws_iam_role_policy_attachment" "bedrock" {
  policy_arn = aws_iam_policy.bedrock.arn
  role       = local.role_name
}

data "aws_iam_policy" "mantle_inference" {
  count = var.enable_mantle_access ? 1 : 0
  name  = "AmazonBedrockMantleInferenceAccess"
}

resource "aws_iam_role_policy_attachment" "mantle_inference" {
  count      = var.enable_mantle_access ? 1 : 0
  policy_arn = data.aws_iam_policy.mantle_inference[0].arn
  role       = local.role_name
}
