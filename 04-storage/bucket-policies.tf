# Политики доступа к бакетам.
# Пользователю с ролью s3.user бакет без политики недоступен: роль даёт только список бакетов
# и GetBucketLocation, а читать и писать объекты разрешает политика. Как только у бакета есть
# политика, всё, что она явно не разрешает, запрещено — в том числе для пользователя Terraform с ролью
# member в проекте: без правила Terraform на 16.10.2026 получал 403 на HeadBucket и GetBucketPolicy,
# и plan всего слоя падал.
# Selectel хранит политику в своём виде: Action по алфавиту, Principal "*" как { AWS = ["*"] }.
# Код написан в том же виде, иначе plan показывает вечный дифф.
# https://docs.selectel.ru/s3/about/manage-access/
# https://docs.selectel.ru/s3/buckets/bucket-policy/about-bucket-policy/

resource "aws_s3_bucket_policy" "avatars" {
  for_each = local.avatar_buckets

  bucket = aws_s3_bucket.buckets[each.key].id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        # Terraform читает все настройки бакета при каждом plan и управляет самой политикой.
        # Действий HeadBucket и *BucketPolicy нет в списке Selectel, поэтому — все действия
        Sid       = "Terraform"
        Effect    = "Allow"
        Principal = { AWS = [local.terraform_user_id] }
        Action    = ["*"]
        Resource  = ["arn:aws:s3:::${each.key}", "arn:aws:s3:::${each.key}/*"]
      },
      {
        # Приложение только загружает аватарки и проверяет бакет в health check
        Sid       = "AppUpload"
        Effect    = "Allow"
        Principal = { AWS = [local.s3_service_users[each.value]] }
        Action    = ["s3:GetObject", "s3:PutObject"]
        Resource  = ["arn:aws:s3:::${each.key}/*"]
      },
      {
        Sid       = "AppHealthCheck"
        Effect    = "Allow"
        Principal = { AWS = [local.s3_service_users[each.value]] }
        Action    = ["s3:GetBucketLocation"]
        Resource  = ["arn:aws:s3:::${each.key}"]
      },
      {
        # Principal "*" в Selectel разрешает чтение объектов всем авторизованным пользователям
        # с доступом к хранилищу. Анонимная выдача по домену определяется публичностью бакета.
        # Общий доступ к списку объектов, версиям и настройкам бакета здесь не разрешаем.
        Sid       = "PublicRead"
        Effect    = "Allow"
        Principal = { AWS = ["*"] }
        Action    = ["s3:GetObject"]
        Resource  = ["arn:aws:s3:::${each.key}/*"]
      },
    ]
  })
}

# Политики бакетов документации. До 20.10.2026 задавались в панели (одно правило github-deploy,
# в котором был и пользователь Terraform). При переносе у деплоя убрано s3:DeleteBucket и ID
# пользователя, которого нет в проекте.
resource "aws_s3_bucket_policy" "docs" {
  for_each = local.docs_buckets

  bucket = aws_s3_bucket.buckets[each.key].id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid       = "Terraform"
        Effect    = "Allow"
        Principal = { AWS = [local.terraform_user_id] }
        Action    = ["*"]
        Resource  = ["arn:aws:s3:::${each.key}", "arn:aws:s3:::${each.key}/*"]
      },
      {
        # Деплой из GitHub: загрузка и удаление файлов сайта (не самого бакета)
        Sid       = "GitHubDeploy"
        Effect    = "Allow"
        Principal = { AWS = local.docs_deployers }
        Action = [
          "s3:AbortMultipartUpload",
          "s3:DeleteObject",
          "s3:DeleteObjectVersion",
          "s3:GetBucketCORS",
          "s3:GetBucketLocation",
          "s3:GetBucketPolicy",
          "s3:GetBucketVersioning",
          "s3:GetObject",
          "s3:GetObjectVersion",
          "s3:ListBucket",
          "s3:ListBucketMultipartUploads",
          "s3:ListBucketVersions",
          "s3:ListMultipartUploadParts",
          "s3:PutBucketObjectLockConfiguration",
          "s3:PutObject",
          "s3:PutObjectLegalHold",
          "s3:PutObjectRetention",
        ]
        Resource = ["arn:aws:s3:::${each.key}", "arn:aws:s3:::${each.key}/*"]
      },
    ]
  })
}

# Перенос существующих политик статики без изменения доступа. Широкие разрешения,
# включая удаление бакета для всех авторизованных пользователей с доступом к хранилищу,
# сохраняются при импорте. Их ограничение — отдельное решение после определения издателей.
resource "aws_s3_bucket_policy" "static" {
  for_each = local.static_policy_buckets

  bucket = aws_s3_bucket.buckets[each.key].id

  policy = jsonencode({
    Version = "2012-10-17"
    Statement = [
      {
        Sid       = "s3-admin"
        Effect    = "Allow"
        Principal = { AWS = ["*"] }
        Action = [
          "s3:AbortMultipartUpload",
          "s3:DeleteBucket",
          "s3:DeleteObject",
          "s3:DeleteObjectVersion",
          "s3:GetBucketCORS",
          "s3:GetBucketLocation",
          "s3:GetBucketPolicy",
          "s3:GetBucketVersioning",
          "s3:GetObject",
          "s3:GetObjectVersion",
          "s3:ListBucket",
          "s3:ListBucketMultipartUploads",
          "s3:ListBucketVersions",
          "s3:ListMultipartUploadParts",
          "s3:PutBucketObjectLockConfiguration",
          "s3:PutObject",
          "s3:PutObjectLegalHold",
          "s3:PutObjectRetention",
        ]
        Resource = ["arn:aws:s3:::${each.key}", "arn:aws:s3:::${each.key}/*"]
      },
    ]
  })
}
