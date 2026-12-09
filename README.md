# template-terraform
Template repository for all terraform module repositories

<!-- BEGIN_TF_DOCS -->
## Requirements

| Name | Version |
|------|---------|
| <a name="requirement_terraform"></a> [terraform](#requirement\_terraform) | ~> 1.5 |
## Providers

No providers.
## Modules

| Name | Source | Version |
|------|--------|---------|
| <a name="module_aws_iam_assumable_roles"></a> [aws\_iam\_assumable\_roles](#module\_aws\_iam\_assumable\_roles) | justadvancetechnology.jfrog.io/virtual-ja-terraform__terraform-aws-modules/iam/aws//modules/iam-assumable-role | ~> 5.44 |
| <a name="module_aws_iam_policies"></a> [aws\_iam\_policies](#module\_aws\_iam\_policies) | justadvancetechnology.jfrog.io/virtual-ja-terraform__terraform-aws-modules/iam/aws//modules/iam-policy | ~> 5.44 |
## Inputs

| Name | Description | Type | Default | Required |
|------|-------------|------|---------|:--------:|
| <a name="input_context"></a> [context](#input\_context) | Project metadata. | <pre>object({<br>    aws_account_name = string<br>    aws_region       = string<br>    aws_region_short = string<br><br>    group_name       = string<br>    project_name     = string<br>    project_code     = string<br>    environment_name = string<br><br>    workload_name  = string<br>    instance_index = number<br>  })</pre> | n/a | yes |
| <a name="input_iam_assumable_roles"></a> [iam\_assumable\_roles](#input\_iam\_assumable\_roles) | Map of assumable roles to create | <pre>map(object({<br>    trusted_role_actions              = optional(list(string), ["sts:AssumeRole", "sts:TagSession"])<br>    trusted_role_arns                 = optional(list(string), [])<br>    trusted_role_services             = optional(list(string), [])<br>    mfa_age                           = optional(number, 86400)<br>    max_session_duration              = optional(number, 3600)<br>    create_role                       = optional(bool, false)<br>    create_instance_profile           = optional(bool, false)<br>    role_path                         = optional(string, "/")<br>    role_requires_mfa                 = optional(bool, true)<br>    role_permissions_boundary_arn     = optional(string, "")<br>    tags                              = optional(map(string), {})<br>    custom_role_policy_names          = optional(list(string), [])<br>    custom_role_policy_arns           = optional(list(string), [])<br>    custom_role_trust_policy          = optional(string, "")<br>    create_custom_role_trust_policy   = optional(bool, false)<br>    number_of_custom_role_policy_arns = optional(number, null)<br>    inline_policy_statements          = optional(any, [])<br>    admin_role_policy_arn             = optional(string, "arn:aws:iam::aws:policy/AdministratorAccess")<br>    poweruser_role_policy_arn         = optional(string, "arn:aws:iam::aws:policy/PowerUserAccess")<br>    readonly_role_policy_arn          = optional(string, "arn:aws:iam::aws:policy/ReadOnlyAccess")<br>    attach_admin_policy               = optional(bool, false)<br>    attach_poweruser_policy           = optional(bool, false)<br>    attach_readonly_policy            = optional(bool, false)<br>    force_detach_policies             = optional(bool, false)<br>    role_description                  = optional(string, "")<br>    role_sts_externalid               = optional(any, [])<br>    allow_self_assume_role            = optional(bool, false)<br>    role_requires_session_name        = optional(bool, false)<br>    role_session_name                 = optional(list(string), ["$${aws:username}"])<br>  }))</pre> | `{}` | no |
| <a name="input_iam_policies"></a> [iam\_policies](#input\_iam\_policies) | Map of policies to create | <pre>map(object({<br>    create_policy = optional(bool, true)<br>    path          = optional(string, "/")<br>    description   = optional(string, "IAM Policy")<br>    policy        = optional(string, "")<br>    tags          = optional(map(string), {})<br>  }))</pre> | `{}` | no |  
## Outputs

| Name | Description |
|------|-------------|
| <a name="output_iam_assumable_roles"></a> [iam\_assumable\_roles](#output\_iam\_assumable\_roles) | Map of assumable roles to create |
| <a name="output_iam_policies"></a> [iam\_policies](#output\_iam\_policies) | Map of policies to create |
<!-- END_TF_DOCS -->