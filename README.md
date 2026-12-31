# aws-bedrock-access

Configures a Nullstone app with access to AWS Bedrock.

This grants the following IAM permissions to the application:
```
- bedrock:InvokeModel*
- bedrock:ListFoundationModels
- bedrock:GetModel
- bedrock:GetFoundationModelAvailability
```

## Bedrock Mantle

Set `enable_mantle_access = true` to attach the AWS managed policy [`AmazonBedrockMantleInferenceAccess`](https://docs.aws.amazon.com/aws-managed-policy/latest/reference/AmazonBedrockMantleInferenceAccess.html) to the app role.
Default: `false`.
