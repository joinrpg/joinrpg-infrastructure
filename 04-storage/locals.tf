locals {
  project     = "joinrpg"
  account_id  = "708726"                           # Номер аккаунта Selectel
  project_id  = "79f07973487d40ccb5da3d907883fa41" # ID проекта JoinRpgCloud
  region      = "ru-6"                             # Пул
  auth_url    = "https://cloud.api.selcloud.ru/identity/v3/"
  s3_endpoint = "https://s3.ru-6.storage.selcloud.ru"

  # Сервисные пользователи приложений с ролью s3.user: имя => ID. Создаются в панели, Terraform ими
  # не управляет. ID — в панели: IAM → Сервисные пользователи → пользователь, под именем
  s3_service_users = {
    "joinrpg-dev-s3-user"   = "1811d040a28043f782e2cf0209801372"
    "joinrpg-prod-s3"       = "13a4b00961d74ac4ba115493784b7587"
    "docs-joinrpg-deployer" = "435b562f03a246b787c5da940fad4ad1"
  }

  # Бакеты документации: публикует их деплой из GitHub.
  docs_buckets = toset(["docs.joinrpg.ru", "docs.dev.joinrpg.ru"])

  # Кому разрешена публикация документации. Второй ID был в политике, заданной в панели, но в списке
  # сервисных пользователей проекта на 20.10.2026 его нет (вероятно, пользователь удалён). Оставлен,
  # чтобы перенос политики в код не менял доступ
  docs_deployers = [
    local.s3_service_users["docs-joinrpg-deployer"],
    "5cd39dfdae9849278377074f646e66ca",
  ]

  # ID сервисного пользователя, под которым работает Terraform (его S3-ключ — в secrets.env).
  # Нужен в политиках бакетов: без явного разрешения политика закрывает бакет и для него
  terraform_user_id = "cc3c03fa3f224505ab37cd43ec0d788d"

  # Бакеты аватарок: бакет => сервисный пользователь приложения, который в него загружает
  avatar_buckets = {
    "joinrpg-dev-avatars"  = "joinrpg-dev-s3-user"
    "joinrpg-prod-avatars" = "joinrpg-prod-s3"
  }

  # Бакет joinrpg-tfstate описан в слое 00-tfstate-bucket.
  # Тип бакета (публичный или приватный), класс хранения, индексная страница и привязанные домены
  # через S3 API не настраиваются — они заданы в панели Selectel и здесь не описаны.
  buckets = toset([
    # JoinRPG
    "joinrpg-prod-avatars",
    "joinrpg-dev-avatars",
    "joinrpg-local-dev-avatars",
    "joinrpg-backups",
    "joinrpg-dev-backups",
    "joinrpg-mssql-backups",
    "joinrpg-webstub",
    "joinrpg.ru",
    "docs.joinrpg.ru",
    "docs.dev.joinrpg.ru",

    # КогдаИгра
    "kogda-igra-webstub",

    # Сайты игр и прочая статика
    "ab.bastilia.ru",
    "alisa.bastilia.ru",
    "alpha.bastilia.ru",
    "badgame.bastilia.ru",
    "blackcity.bastilia.ru",
    "bsg.bastilia.ru",
    "coldwar.bastilia.ru",
    "dostoevsky.bastilia.ru",
    "honor.bastilia.ru",
    "ice.bastilia.ru",
    "kievrus.bastilia.ru",
    "krynn.bastilia.ru",
    "lost.bastilia.ru",
    "poselok.bastilia.ru",
    "static.rating.bastilia.ru",
    "wheel.bastilia.ru",
    "honor-avatars.tsarevs.ru",
    "kievrus.tsarevs.ru",
    "wheel.tsarevs.ru",
    "leotsarev.ru",
    "return-avatars.leotsarev.ru",
    "code.rpg.ru",
    "external-images.larp-handbook.ru",
    "magellan2018.ru",
    "steam2016.ru",
    "vedmak2014.ru",
    "gamesites-backup",
  ])
}
