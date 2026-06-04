resource "aws_security_group" "main" {
  name  = "${var.project}-${var.environment}-${var.sg_name}"
  description = "Allow TLS traffic for ${var.project} in ${var.environment} for component ${var.sg_name}"
  vpc_id = var.vpc_id
  tags = merge(local.common_tags,{
    Name = "${var.project}-${var.environment}-${var.sg_name}"
  })
  //  no ingress  rules in this block

  // firewall rules
#   egress {
#     from_port = 0
#     to_port = 0
#     protocol = "-1"  // All protocol TCP,UDP etc
#     cidr_blocks = ["0.0.0.0/0"]  // whole network
#   }

  //  don't use ingrees and engress arguments inside SG group
}