# 5️⃣ Elastic IP for the NAT Gateway
resource "aws_eip" "nat_eip" {
  domain = "vpc"
}

# 6️⃣ NAT Gateway
resource "aws_nat_gateway" "devops-nat" {
  allocation_id = aws_eip.nat_eip.id
  subnet_id     = aws_subnet.public-subnet.0.id

  tags = {
    name = "Devops-IGW"
  }
  depends_on = [aws_internet_gateway.default]
}