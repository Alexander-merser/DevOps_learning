output "hello_file" {
  value       = local_file.hello.filename
  description = "Путь к файлу приветствия"
}

output "env_files" {
  value       = local_file.env[*].filename
  description = "Файлы окружений"
}
