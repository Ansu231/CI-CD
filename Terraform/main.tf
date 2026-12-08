# Fetch the latest Amazon Linux 2023 AMI
data "aws_ssm_parameter" "amazon_linux" {
  name = "/aws/service/ami-amazon-linux-latest/al2023-ami-kernel-default-x86_64"
}
resource "aws_instance" "my_instance_name" {

    instance_type = "t3.micro"
    ami = data.aws_ssm_parameter.amazon_linux.value

    tags ={
        name =" testing instance"
        created_on = "2026-12-06"
    }
}