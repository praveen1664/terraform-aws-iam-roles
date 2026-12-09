locals {
  project_code       = replace(lower(var.context.project_code), "-", "")
  policy_name_format = replace("pol-${local.project_code}-${var.context.workload_name}-%s-${var.context.environment_name}", "--", "-")
  role_name_prefix   = replace("rol-${local.project_code}-${var.context.workload_name}-%s-${var.context.environment_name}", "--", "-")
}
