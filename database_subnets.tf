resource "aws_subnet" "database" {
  count = length(var.database_subnets)

  vpc_id            = aws_vpc.main.id
  cidr_block        = var.database_subnets[count.index].cidr
  availability_zone = var.database_subnets[count.index].availability_zone
  #cidr_block        = element(var.database_subnets, count.index)["cidr"]
  #availability_zone = element(var.database_subnets, count.index)["availability_zone"]



  tags = {
    #Name        = "${var.project_name}-${var.environment}-database-${count.index + 1}"
    Name        = var.database_subnets[count.index].name
    Environment = var.environment
  }

  depends_on = [
    aws_vpc_ipv4_cidr_block_association.main
  ]
}

resource "aws_network_acl" "database" {
  vpc_id = aws_vpc.main.id

  egress {
    rule_no    = 200
    protocol   = "-1"
    action     = "allow"
    from_port  = 0
    to_port    = 0
    cidr_block = "0.0.0.0/0"
  }
  tags = {
    Name = format("%s-databases", var.project_name)
  }

}

resource "aws_network_acl_rule" "deny" {
  network_acl_id = aws_network_acl.database.id
  rule_number    = "500"
  rule_action    = "deny"

  protocol = "-1"

  cidr_block = "0.0.0.0/0"
  from_port  = 0
  to_port    = 0

}

resource "aws_network_acl_association" "database" {
  count = length(var.database_subnets)

  subnet_id      = aws_subnet.database[count.index].id
  network_acl_id = aws_network_acl.database.id

}

resource "aws_network_acl_rule" "allow_3306" {
  count = length(var.private_subnets)
  #description = "Allow MySQL traffic from private subnets"

  network_acl_id = aws_network_acl.database.id
  rule_number    = 150 + count.index
  rule_action    = "allow"

  protocol = "tcp"
  egress   = false

  from_port = 3306
  to_port   = 3306

  cidr_block = aws_subnet.private[count.index].cidr_block
}

resource "aws_network_acl_rule" "allow_6379" {
  count = length(var.private_subnets)
  #description = "Allow Redis traffic from private subnets"


  network_acl_id = aws_network_acl.database.id
  rule_number    = 200 + count.index
  rule_action    = "allow"

  protocol = "tcp"
  egress   = false

  from_port = 6379
  to_port   = 6379

  cidr_block = aws_subnet.private[count.index].cidr_block
}

