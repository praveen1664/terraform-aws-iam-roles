output "iam_policies" {
  description = "Map of policies to create"
  value = { for k, v in module.aws_iam_policies : k => {
    id   = v.id
    arn  = v.arn
    name = v.name
  } }
}

output "iam_assumable_roles" {
  description = "Map of assumable roles to create"
  value = { for k, v in module.aws_iam_assumable_roles : k => {
    id   = v.iam_role_unique_id
    arn  = v.iam_role_arn
    name = v.iam_role_name
  } }
}
