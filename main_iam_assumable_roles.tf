module "aws_iam_assumable_roles" {
  source   = "justadvancetechnology.jfrog.io/virtual-ja-terraform__terraform-aws-modules/iam/aws//modules/iam-assumable-role"
  version  = "~> 5.44"
  for_each = var.iam_assumable_roles

  trusted_role_actions              = each.value.trusted_role_actions
  trusted_role_arns                 = each.value.trusted_role_arns
  trusted_role_services             = each.value.trusted_role_services
  mfa_age                           = each.value.mfa_age
  max_session_duration              = each.value.max_session_duration
  create_role                       = each.value.create_role
  create_instance_profile           = each.value.create_instance_profile
  role_name                         = format(local.role_name_prefix, each.key)
  role_path                         = each.value.role_path
  role_requires_mfa                 = each.value.role_requires_mfa
  role_permissions_boundary_arn     = each.value.role_permissions_boundary_arn
  tags                              = each.value.tags
  custom_role_policy_arns           = concat([for name in each.value.custom_role_policy_names : module.aws_iam_policies[name].arn], each.value.custom_role_policy_arns)
  custom_role_trust_policy          = each.value.custom_role_trust_policy
  create_custom_role_trust_policy   = each.value.create_custom_role_trust_policy
  number_of_custom_role_policy_arns = each.value.number_of_custom_role_policy_arns
  inline_policy_statements          = each.value.inline_policy_statements
  admin_role_policy_arn             = each.value.admin_role_policy_arn
  poweruser_role_policy_arn         = each.value.poweruser_role_policy_arn
  readonly_role_policy_arn          = each.value.readonly_role_policy_arn
  attach_admin_policy               = each.value.attach_admin_policy
  attach_poweruser_policy           = each.value.attach_poweruser_policy
  attach_readonly_policy            = each.value.attach_readonly_policy
  force_detach_policies             = each.value.force_detach_policies
  role_description                  = each.value.role_description
  role_sts_externalid               = each.value.role_sts_externalid
  allow_self_assume_role            = each.value.allow_self_assume_role
  role_requires_session_name        = each.value.role_requires_session_name
  role_session_name                 = each.value.role_session_name

  depends_on = [module.aws_iam_policies]
}
