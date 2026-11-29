resource github_repository_ruleset "branch_protection_rules" {
    provider     = gh
    name         = "branch_protection_rules"
    repository   = github_repository.sandbox.name
    target       = "branch"
    enforcement  = "active"

    conditions {
      ref_name {
        include = [ "~DEFAULT_BRANCH" ]
        exclude = []
      }
    }

    bypass_actors {
        actor_id    = 5
        actor_type  = "RepositoryRole"
        bypass_mode = "pull_request"
    }

    rules {
        non_fast_forward = true
        pull_request {
            allowed_merge_methods           = [ "merge", "squash" ]
            require_code_owner_review       = false
            required_approving_review_count = 1
        }
        deletion        = true
    }
}