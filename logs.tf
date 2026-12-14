locals {
  // Log types exported to CloudWatch. Aurora writes each type to
  // /aws/rds/cluster/<cluster-identifier>/<log-type>.
  log_exports = ["error", "slowquery"]
}

resource "aws_cloudwatch_log_group" "this" {
  for_each = toset(local.log_exports)

  name              = "/aws/rds/cluster/${local.resource_name}/${each.key}"
  retention_in_days = 90
  kms_key_id        = aws_kms_key.this.arn
  tags              = local.tags
}

// Assumed by the Nullstone agent to read logs and metrics; no long-lived keys.
resource "aws_iam_role" "log_reader" {
  name               = "log-reader-${local.resource_name}"
  tags               = local.tags
  assume_role_policy = data.aws_iam_policy_document.log_reader_assume.json
}

data "aws_iam_policy_document" "log_reader_assume" {
  statement {
    effect = "Allow"

    actions = [
      "sts:AssumeRole",
      "sts:SetSourceIdentity",
    ]

    principals {
      type        = "AWS"
      identifiers = [local.ns_agent_user_arn]
    }
  }
}

resource "aws_iam_role_policy" "log_reader" {
  name   = "AllowReadLogsAndMetrics"
  role   = aws_iam_role.log_reader.name
  policy = data.aws_iam_policy_document.log_reader.json
}

data "aws_iam_policy_document" "log_reader" {
  statement {
    sid    = "AllowReadLogs"
    effect = "Allow"

    actions = [
      "logs:Get*",
      "logs:List*",
      "logs:StartQuery",
      "logs:StopQuery",
      "logs:TestMetricFilter",
      "logs:Filter*"
    ]

    // Log group actions need the bare ARN; log stream actions need the `:*` form.
    resources = flatten([for group in aws_cloudwatch_log_group.this : [group.arn, "${group.arn}:*"]])
  }

  statement {
    sid       = "AllowGetMetrics"
    effect    = "Allow"
    resources = ["*"] // Metrics cannot be restricted by resource

    actions = [
      "cloudwatch:GetMetricData",
      "cloudwatch:GetMetricStatistics",
      "cloudwatch:ListMetrics",
    ]
  }
}
