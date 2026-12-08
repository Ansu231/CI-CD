output "instance_id" {
    value = aws_instance.my_instance_name.id
    description ="The ID of the created EC2 instance"
}

output "instance_public_ip" {
    value = aws_instance.my_instance_name.public_ip
    description = "The public IP address of the created EC2 instance"
}