resource "aws_iam_user" "developer_user" {
  name = var.developer_user_name
}

resource "aws_iam_user_group_membership" "developer_membership" {
  user   = aws_iam_user.developer_user.name
  groups = [aws_iam_group.developer.name]
}

resource "aws_iam_user_login_profile" "login" {
  user                    = aws_iam_user.developer_user.name
  password_reset_required = true
}
