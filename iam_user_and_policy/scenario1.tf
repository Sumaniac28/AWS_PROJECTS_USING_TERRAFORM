variable "username" {
  type    = list(string)
  default = ["user1", "user2", "user3"]
}

resource "aws_iam_user" "userList" {
  count = length(var.username)
  name  = element(var.username, count.index)
}

resource "aws_iam_group" "dev_group" {
  name = "Developer"
}

resource "aws_iam_group_membership" "user_group_membership" {
  name = "dev-group-membership"
  users = aws_iam_user.userList[*].name
  group = aws_iam_group.dev_group.name
}