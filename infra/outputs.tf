output "configured_app_name" {
  description = "Имя приложения из конфигурации IaC"
  value       = var.app_name
}

output "configured_replicas" {
  description = "Заданное количество реплик"
  value       = var.replicas
}
