resource "null_resource" "provision_public_servers" {
  count = length(var.public_subnet_cidr)

  # Copy the script to the instance
  provisioner "file" {
    source      = "script.sh"
    destination = "/tmp/script.sh"

    connection {
      type        = "ssh"
      user        = "ubuntu"
      private_key = file("new-key.pem")
      host        = aws_instance.public_servers[count.index].public_ip
      timeout     = "5m"
    }
  }

  # Execute script remotely
  provisioner "remote-exec" {
    inline = [
      "sudo chmod +x /tmp/script.sh",
      "sudo /tmp/script.sh",
      "sudo apt update -y",
      "sudo apt install jq unzip -y"
    ]

    connection {
      type        = "ssh"
      user        = "ubuntu"
      private_key = file("new-key.pem")
      host        = aws_instance.public_servers[count.index].public_ip
      timeout     = "5m"
    }
  }

  # Save public IP locally
  provisioner "local-exec" {
    command = <<EOF
echo "${aws_instance.public_servers[count.index].public_ip}" >> public_server_details.txt
EOF
  }

  depends_on = [aws_instance.public_servers]
}
