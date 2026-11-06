# AWS S3 Basics

## Установка CLI

```bash
aws configure   # введи access key, secret, region
```

## Основные команды

```bash
aws s3 ls
aws s3 mb s3://my-devops-learning-bucket
aws s3 cp file.txt s3://my-devops-learning-bucket/
aws s3 sync ./local s3://my-devops-learning-bucket/remote --delete
aws s3 rm s3://my-devops-learning-bucket/file.txt
aws s3 rb s3://my-devops-learning-bucket --force
```

## Best practices

- Включи versioning.
- Шифруй (SSE-S3 или SSE-KMS).
- Блокируй публичный доступ по умолчанию.
- Используй lifecycle-политики.
- Для IaC — ресурс `aws_s3_bucket` в Terraform.
