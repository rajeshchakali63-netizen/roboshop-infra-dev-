locals {
  public_subnet_id = split(",", data.aws_ssm_parameter.public_subnet_id.value)
  frontend_alb_sg_id = data.aws_ssm_parameter.frontend_alb_sg_id.value
  common_name ="${var.project}-${var.environment}"
  frontend_alb_certificate_arn = data.aws_ssm_parameter.frontend_alb_certificate_arn.value
  common_tags = {
    Project = var.project
    Environment =var.environment
    Terraform = "true"
  }
}