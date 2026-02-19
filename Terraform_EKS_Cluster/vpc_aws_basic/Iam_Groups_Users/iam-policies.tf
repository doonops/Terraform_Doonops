resource "aws_iam_policy" "devops_policy" {
  name = "devops-full-access"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect   = "Allow"
        Action   = ["ec2:*", "s3:*"]
        Resource = "*"
      }
    ]
  })
}


resource "aws_iam_policy" "developer_policy" {
  name = "developer-limited-access"

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [

      # EC2 create/update/describe/start/stop (NO delete)
      {
        Effect = "Allow"
        Action = [
          "ec2:RunInstances",
          "ec2:StartInstances",
          "ec2:StopInstances",
          "ec2:Describe*",
          "ec2:CreateTags",
          "ec2:ModifyInstanceAttribute"
        ]
        Resource = "*"
      },

      # S3 read only
      {
        Effect = "Allow"
        Action = [
          "s3:GetObject",
          "s3:ListBucket"
        ]
        Resource = "*"
      }
    ]
  })
}
