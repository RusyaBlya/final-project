variable "app_name" {
  description = "Имя развертываемого облачного сервиса"
  type        = string
  default     = "cloud-demo"
}

variable "replicas" {
  description = "Количество реплик приложения"
  type        = number
  default     = 2
}

variable "environment" {
  description = "Целевое окружение"
  type        = string
  default     = "testing-kind"
}
