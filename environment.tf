resource "github_repository_environment" "release" {
  provider            = gh
  environment         = "release"
  repository          = github_repository.sandbox.name
  prevent_self_review = false
  reviewers {
    users = [data.github_user.current.id]
  }
  deployment_branch_policy {
    protected_branches     = false
    custom_branch_policies = true
  }
}

resource "github_repository_environment_deployment_policy" "main_only" {
  provider       = gh
  repository     = github_repository.sandbox.name
  environment    = github_repository_environment.release.environment
  branch_pattern = "main"
}

resource "github_actions_environment_secret" "release_secret" {
  provider    = gh
  repository  = github_repository.sandbox.name
  environment = github_repository_environment.release.environment
  secret_name = "RELEASE_SECRET"
  plaintext_value = var.release_secret
}

variable "release_secret" {
    description = "Secret value for the release environment"
    type        = string
    
    validation {
        condition     = can(regex("^[a-zA-Z0-9_-]+$", var.release_secret))
        error_message = "The secret value must only contain alphanumeric characters, hyphens, or underscores"
    }
}