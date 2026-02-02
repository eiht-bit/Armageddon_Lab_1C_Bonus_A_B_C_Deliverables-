# Explanation: Outputs are your mission report—what got built and where to find it.
output "success_vpc_id" {
  value = aws_vpc.success_vpc01.id
}

output "success_public_subnet_ids" {
  value = aws_subnet.success_public_subnets[*].id
}

output "success_private_subnet_ids" {
  value = aws_subnet.success_private_subnets[*].id
}

# output "success_ec2_instance_id" {
#   value = aws_instance.success_ec201.id
# }

# output "success_ec2_public_ip" {
#   value = aws_instance.success_ec201.public_ip
# }

output "success_rds_endpoint" {
  value = aws_db_instance.success_rds01.address
}

output "success_sns_topic_arn" {
  value = aws_sns_topic.success_sns_topic01.arn
}

output "success_log_group_name" {
  value = aws_cloudwatch_log_group.success_log_group01.name
}

############################################
# Bonus-A outputs
############################################

# Explanation: These outputs prove Success built private hyperspace lanes (endpoints) instead of public chaos.
output "success_vpce_ssm_id" {
  description = "VPC Endpoint ID for SSM"
  value       = aws_vpc_endpoint.success_vpce_ssm01.id
}

output "success_vpce_ec2messages_id" {
  description = "VPC Endpoint ID for EC2 Messages"
  value       = aws_vpc_endpoint.success_vpce_ec2messages01.id
}

output "success_vpce_ssmmessages_id" {
  description = "VPC Endpoint ID for SSM Messages"
  value       = aws_vpc_endpoint.success_vpce_ssmmessages01.id
}

output "success_vpce_logs_id" {
  description = "VPC Endpoint ID for CloudWatch Logs"
  value       = aws_vpc_endpoint.success_vpce_logs01.id
}

output "success_vpce_secrets_id" {
  description = "VPC Endpoint ID for Secrets Manager"
  value       = aws_vpc_endpoint.success_vpce_secrets01.id
}

output "success_vpce_kms_id" {
  description = "VPC Endpoint ID for KMS"
  value       = aws_vpc_endpoint.success_vpce_kms01.id
}

output "success_vpce_s3_id" {
  description = "VPC Endpoint ID for S3 (Gateway)"
  value       = aws_vpc_endpoint.success_vpce_s3_gw01.id
}

output "success_private_ec2_instance_id" {
  description = "Private EC2 Instance ID (Bonus A)"
  value       = aws_instance.success_ec201_private_bonus.id
}

output "success_vpce_security_group_id" {
  description = "Security Group ID for VPC Endpoints"
  value       = aws_security_group.success_vpce_sg01.id
}

############################################
# Bonus-B Outputs
############################################

output "success_alb_dns_name" {
  description = "ALB DNS name (use this to test BEFORE domain setup)"
  value       = aws_lb.success_alb01.dns_name
}

output "success_app_fqdn" {
  description = "Your custom domain app URL"
  value       = "https://${var.app_subdomain}.${var.domain_name}"
}

output "success_target_group_arn" {
  value = aws_lb_target_group.success_tg01.arn
}

output "success_acm_cert_arn" {
  value = aws_acm_certificate.success_acm_cert01.arn
}

output "success_waf_arn" {
  value = var.enable_waf ? aws_wafv2_web_acl.success_waf01[0].arn : null
}

output "success_dashboard_name" {
  value = aws_cloudwatch_dashboard.success_dashboard01.dashboard_name
}

output "success_apex_url" {
  description = "Root domain URL"
  value       = "https://${var.domain_name}"
}

output "success_alb_logs_bucket_name" {
  value = var.enable_alb_access_logs ? aws_s3_bucket.success_alb_logs_bucket01[0].bucket : null
}

output "success_waf_log_group_name" {
  value = var.enable_waf && var.waf_log_destination == "cloudwatch" ? aws_cloudwatch_log_group.success_waf_log_group01[0].name : null
}

output "success_route53_zone_id" {
  description = "Route53 Hosted Zone ID - I WILL USE THESE NAMESERVERS IN GODADDY"
  value       = local.success_zone_id
}

output "success_route53_nameservers" {
  description = "i need to remember to COPY THESE to GoDaddy nameserver settings"
  value       = var.manage_route53_in_terraform ? aws_route53_zone.success_zone01[0].name_servers : null
}

output "success_app_url_https" {
  value = "https://${var.app_subdomain}.${var.domain_name}"
}
