variable "context" {
  description = "Project metadata."
  type = object({
    aws_account_name = string
    aws_region       = string
    aws_region_short = string

    group_name       = string
    project_name     = string
    project_code     = string
    environment_name = string

    workload_name  = string
    instance_index = number
  })
}

variable "iam_policies" {
  description = "Map of policies to create"
  type = map(object({
    create_policy = optional(bool, true)
    path          = optional(string, "/")
    description   = optional(string, "IAM Policy")
    policy        = optional(string, "")
    tags          = optional(map(string), {})
  }))
  default = {}
}

variable "iam_assumable_roles" {
  description = "Map of assumable roles to create"
  type = map(object({
    trusted_role_actions              = optional(list(string), ["sts:AssumeRole", "sts:TagSession"])
    trusted_role_arns                 = optional(list(string), [])
    trusted_role_services             = optional(list(string), [])
    mfa_age                           = optional(number, 86400)
    max_session_duration              = optional(number, 3600)
    create_role                       = optional(bool, false)
    create_instance_profile           = optional(bool, false)
    role_path                         = optional(string, "/")
    role_requires_mfa                 = optional(bool, true)
    role_permissions_boundary_arn     = optional(string, "")
    tags                              = optional(map(string), {})
    custom_role_policy_names          = optional(list(string), [])
    custom_role_policy_arns           = optional(list(string), [])
    custom_role_trust_policy          = optional(string, "")
    create_custom_role_trust_policy   = optional(bool, false)
    number_of_custom_role_policy_arns = optional(number, null)
    inline_policy_statements          = optional(any, [])
    admin_role_policy_arn             = optional(string, "arn:aws:iam::aws:policy/AdministratorAccess")
    poweruser_role_policy_arn         = optional(string, "arn:aws:iam::aws:policy/PowerUserAccess")
    readonly_role_policy_arn          = optional(string, "arn:aws:iam::aws:policy/ReadOnlyAccess")
    attach_admin_policy               = optional(bool, false)
    attach_poweruser_policy           = optional(bool, false)
    attach_readonly_policy            = optional(bool, false)
    force_detach_policies             = optional(bool, false)
    role_description                  = optional(string, "")
    role_sts_externalid               = optional(any, [])
    allow_self_assume_role            = optional(bool, false)
    role_requires_session_name        = optional(bool, false)
    role_session_name                 = optional(list(string), ["$${aws:username}"])
  }))
  default = {}
}
