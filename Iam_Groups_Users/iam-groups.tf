resource "aws_iam_group" "devops" {
  name = "devops"
}

resource "aws_iam_group" "developer" {
  name = "developer"
}

resource "aws_iam_group_policy_attachment" "devops_attach" {
  group      = aws_iam_group.devops.name
  policy_arn = aws_iam_policy.devops_policy.arn
}

resource "aws_iam_group_policy_attachment" "developer_attach" {
  group      = aws_iam_group.developer.name
  policy_arn = aws_iam_policy.developer_policy.arn
}
