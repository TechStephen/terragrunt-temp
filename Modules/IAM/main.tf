variable "role_name" {}
variable "mgmt_account_id" {}

resource "aws_iam_role" "terraform_exec" {
  name = var.role_name

  assume_role_policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Effect = "Allow"
        Principal = {
          AWS = "arn:aws:iam::${var.mgmt_account_id}:role/TerraformExecutionRole"
        }
        Action = "sts:AssumeRole"
      }
    ]
  })
}

resource "aws_iam_role_policy_attachment" "admin_attach" {
  role       = aws_iam_role.terraform_exec.name
  policy_arn = "arn:aws:iam::aws:policy/AdministratorAccess"
}
