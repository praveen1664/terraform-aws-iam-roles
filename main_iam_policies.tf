module "aws_iam_policies" {
  source   = "justadvancetechnology.jfrog.io/virtual-ja-terraform__terraform-aws-modules/iam/aws//modules/iam-policy"
  version  = "~> 5.44"
  for_each = var.iam_policies

  create_policy = each.value.create_policy
  name          = format(local.policy_name_format, each.key)
  path          = each.value.path
  description   = each.value.description
  policy        = each.value.policy
  tags          = each.value.tags
}
