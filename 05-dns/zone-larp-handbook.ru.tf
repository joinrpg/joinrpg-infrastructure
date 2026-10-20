# Записи зоны larp-handbook.ru. Ключ — <имя>/<тип>.
locals {
  larp_handbook_ru = {
    "larp-handbook.ru./A" = {
      ttl     = 3600
      records = ["176.53.231.74"]
    }
    "external-images.larp-handbook.ru./CNAME" = {
      ttl     = 3600
      records = ["external-images.larp-handbook.ru.website.yandexcloud.net."]
    }
  }
}
