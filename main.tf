resource github_repository sandbox {
    provider    = gh
    visibility  = "public"
    name        = var.repository_name
    description = "Terraform learning repository"
    delete_branch_on_merge = true
}

moved {
    from = github_repository.tf-sandbox
    to   = github_repository.sandbox
}

variable repository_name {
    description = "Name of the GitHub repository"
    type        = string

    validation {
        condition     = can(regex("^[a-zA-Z0-9_-]+$", var.repository_name))
        error_message = "The repository name must only contain alphanumeric characters, hyphens, or underscores"
    }
}