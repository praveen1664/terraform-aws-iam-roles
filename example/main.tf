module "this" {
  source = "../"

  context = {
    aws_account_name = "mock-account"
    aws_region       = "eu-central-1"
    aws_region_short = "euce1"

    group_name       = "mock-group"
    project_name     = "mock-project"
    project_code     = "mock-code"
    environment_name = "mock-env"

    workload_name  = "mock-workload"
    instance_index = 1
  }
}
