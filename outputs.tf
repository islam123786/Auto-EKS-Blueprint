output "ec2_public_ip" {
  value = module.ec2.public_ip
}

output "ec2_ssh_command" {
  value = "ssh -i ./master-key ec2-user@${module.ec2.public_ip}"
}