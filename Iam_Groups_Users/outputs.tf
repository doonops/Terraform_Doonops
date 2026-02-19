output "console_login_url" {
  value = "https://signin.aws.amazon.com/console"
}

output "iam_username" {
  value = aws_iam_user.developer_user.name
}

output "iam_password" {
  value     = aws_iam_user_login_profile.login.password
  sensitive = true
}
