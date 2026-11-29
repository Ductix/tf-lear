data github_user current {
    provider = gh
    username = ""
}

output "current_github_login" {
  value = "${data.github_user.current.login}"
}
