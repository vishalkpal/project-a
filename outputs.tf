output "alb_dns" {
  value = module.alb.alb_dns
}

output "ecs_service" {
  value = module.ecs.service_name
}

output "rds_endpoint" {
  value = module.rds.db_endpoint
}
