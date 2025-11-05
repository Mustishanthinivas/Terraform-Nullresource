# EC2 Instances
resource "aws_instance" "public-servers" {
  count                       = length(var.public_subnet_cidr)
  ami                         = var.imagename
  instance_type               = var.instance_type
  key_name                    = var.key_name
  subnet_id                   = element(aws_subnet.public-subnet.*.id, count.index)
  vpc_security_group_ids      = [aws_security_group.allow_all.id]
  associate_public_ip_address = true

  tags = {
    Name       = "${var.vpc_name}-publicserver-${count.index + 1}"
    Env        = "Prod"
    Owner      = "Sree"
    CostCenter = "ABCD"
  }
  lifecycle {
    create_before_destroy = true
    prevent_destroy       = true
    #ignore_changes        = [tags]
  }
}





# Optional: Private servers (commented out)
# resource "aws_instance" "private-servers" {
#   count                       = length(var.private_subnet_cidr)
#   ami                         = var.imagename
#   instance_type               = var.instance_type
#   key_name                    = var.key_name
#   subnet_id                   = element(aws_subnet.private-subnet.*.id, count.index)
#   vpc_security_group_ids      = [aws_security_group.allow_all.id]
#   associate_public_ip_address = true
#   tags = {
#     Name       = "${var.vpc_name}-privateserver-${count.index + 1}"
#     Env        = "Prod"
#     Owner      = "Sree"
#     CostCenter = "ABCD"
/*lifecycle {
    create_before_destroy = true
    prevent_destroy       = true
    #ignore_changes        = [tags]
  }
#   }
#   user_data = <<-EOF
#     #!/bin/bash
#     apt-get update -y
#     apt-get install -y nginx jq
#     systemctl enable nginx
#     systemctl start nginx
#     echo "<h1>Hello from Terraform on ${var.vpc_name}-publicserver-${count.index + 1}</h1>" > /var/www/html/index.nginx-debian.html
#   EOF
# }
*/