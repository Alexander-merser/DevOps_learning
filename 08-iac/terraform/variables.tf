variable "name" {
  description = "Имя для приветствия"
  type        = string
  default     = "DevOps"
}

variable "environments" {
  description = "Список окружений"
  type        = list(string)
  default     = ["dev", "staging", "prod"]
}
