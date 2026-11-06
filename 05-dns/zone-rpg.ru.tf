# Записи зоны rpg.ru. Ключ — <имя>/<тип>.
# Apex SOA и NS создаёт Selectel; NS-делегирования поддоменов сохраняем.
locals {
  rpg_ru = {
    "*.rpg.ru./A" = {
      ttl     = 3600
      records = ["217.23.134.90"]
    }
    "16.rpg.ru./A" = {
      ttl     = 3600
      records = ["217.23.134.90"]
    }
    "1905.rpg.ru./A" = {
      ttl     = 3600
      records = ["95.163.101.9"]
    }
    "1905.rpg.ru./MX" = {
      ttl     = 3600
      records = ["10 mx.yandex.ru."]
    }
    "4gt67l6l66gh.rpg.ru./CNAME" = {
      ttl     = 3600
      records = ["gv-7hp3k6kmmt2bmv.dv.googlehosted.com."]
    }
    "apocryph.rpg.ru./CNAME" = {
      ttl     = 3600
      records = ["ghs.google.com."]
    }
    "articles.rpg.ru./A" = {
      ttl     = 3600
      records = ["217.23.134.90"]
    }
    "billing.rpg.ru./A" = {
      ttl     = 3600
      records = ["95.163.101.6"]
    }
    "blackcompany.rpg.ru./A" = {
      ttl     = 3600
      records = ["95.163.101.9"]
    }
    "blackcompany.rpg.ru./MX" = {
      ttl     = 3600
      records = ["10 mx.yandex.ru."]
    }
    "bugs.rpg.ru./A" = {
      ttl     = 3600
      records = ["217.23.134.90"]
    }
    "calendar.rpg.ru./A" = {
      ttl     = 3600
      records = ["95.163.101.9"]
    }
    "code.rpg.ru./A" = {
      ttl     = 3600
      records = ["176.53.231.74"]
    }
    "comcon.rpg.ru./A" = {
      ttl     = 3600
      records = ["217.23.134.90"]
    }
    "deus.rpg.ru./A" = {
      ttl     = 3600
      records = ["109.95.212.27"]
    }
    "deus.rpg.ru./MX" = {
      ttl     = 3600
      records = ["10 mx.yandex.net."]
    }
    "deus.rpg.ru./TXT" = {
      ttl     = 3600
      records = ["\"MS=ms55816874\""]
    }
    "dreams.rpg.ru./A" = {
      ttl     = 3600
      records = ["217.23.134.90"]
    }
    "drill.rpg.ru./A" = {
      ttl     = 3600
      records = ["217.23.134.90"]
    }
    "em300078.mirrorland.rpg.ru./CNAME" = {
      ttl     = 3600
      records = ["return.smtp2go.net."]
    }
    "forum.rpg.ru./A" = {
      ttl     = 3600
      records = ["95.163.101.14"]
    }
    "future.rpg.ru./A" = {
      ttl     = 3600
      records = ["217.23.134.90"]
    }
    "greece.rpg.ru./A" = {
      ttl     = 3600
      records = ["95.163.101.9"]
    }
    "japan.rpg.ru./NS" = {
      ttl = 3600
      records = [
        "ns1.masterhost.ru.",
        "ns2.masterhost.ru.",
      ]
    }
    "jerusalem.rpg.ru./MX" = {
      ttl     = 3600
      records = ["10 mx.yandex.ru."]
    }
    "jerusalem.rpg.ru./NS" = {
      ttl = 3600
      records = [
        "ns.masterhost.ru.",
        "ns1.masterhost.ru.",
        "ns2.masterhost.ru.",
      ]
    }
    "lib.rpg.ru./A" = {
      ttl     = 3600
      records = ["95.163.101.9"]
    }
    "lib.rpg.ru./MX" = {
      ttl     = 3600
      records = ["10 mx.yandex.ru."]
    }
    "link.mirrorland.rpg.ru./CNAME" = {
      ttl     = 3600
      records = ["track.smtp2go.net."]
    }
    "links.rpg.ru./A" = {
      ttl     = 3600
      records = ["217.23.134.90"]
    }
    "mirkwood.rpg.ru./A" = {
      ttl     = 3600
      records = ["217.23.134.90"]
    }
    "mirrorland.rpg.ru./A" = {
      ttl     = 3600
      comment = "Сайт клуба танцев Бодхи https://t.me/bodhij\nПока показывает на handyhost"
      records = ["109.95.212.31"]
    }
    "new.rpg.ru./A" = {
      ttl     = 3600
      records = ["82.144.221.61"]
    }
    "new1905.rpg.ru./A" = {
      ttl     = 3600
      records = ["95.163.101.9"]
    }
    "newforum.rpg.ru./A" = {
      ttl     = 3600
      records = ["95.163.101.9"]
    }
    "nin.rpg.ru./A" = {
      ttl     = 3600
      records = ["217.23.134.90"]
    }
    "nn.rpg.ru./A" = {
      ttl     = 3600
      records = ["217.23.134.90"]
    }
    "ns.rpg.ru./A" = {
      ttl     = 3600
      records = ["217.23.134.93"]
    }
    "ns1.rpg.ru./A" = {
      ttl     = 3600
      records = ["217.23.134.90"]
    }
    "oh.rpg.ru./A" = {
      ttl     = 3600
      records = ["95.163.101.9"]
    }
    "old.rpg.ru./A" = {
      ttl     = 3600
      records = ["213.252.75.93"]
    }
    "rpg.ru./A" = {
      ttl     = 3600
      records = ["176.53.231.74"]
    }
    "rpg.ru./MX" = {
      ttl     = 3600
      records = ["10 mx.yandex.ru."]
    }
    "rpg.ru./TXT" = {
      ttl     = 3600
      records = ["\"google-site-verification=Z8B5vWLSdaTnkKw8uSNg1cJqmNBjShdOAM5Rer_53zY\""]
    }
    "s300078._domainkey.mirrorland.rpg.ru./CNAME" = {
      ttl     = 3600
      records = ["dkim.smtp2go.net."]
    }
    "search.rpg.ru./A" = {
      ttl     = 3600
      records = ["95.163.101.9"]
    }
    "shatz.rpg.ru./A" = {
      ttl     = 3600
      records = ["95.163.101.9"]
    }
    "soft.rpg.ru./A" = {
      ttl     = 3600
      records = ["95.163.101.9"]
    }
    "tc.rpg.ru./A" = {
      ttl     = 3600
      records = ["51.250.82.223"]
    }
    "tc2.rpg.ru./NS" = {
      ttl = 3600
      records = [
        "ns1.webhost1.ru.",
        "ns2.webhost1.ru.",
        "ns3.webhost1.ru.",
        "ns4.webhost1.ru.",
      ]
    }
    "tv.rpg.ru./A" = {
      ttl     = 3600
      records = ["217.23.134.90"]
    }
    "tv1.rpg.ru./A" = {
      ttl     = 3600
      records = ["217.23.134.90"]
    }
    "video.rpg.ru./A" = {
      ttl     = 3600
      records = ["217.23.134.90"]
    }
    "video1.rpg.ru./A" = {
      ttl     = 3600
      records = ["217.23.134.90"]
    }
    "we.rpg.ru./A" = {
      ttl     = 3600
      records = ["217.23.134.90"]
    }
    "wiki.rpg.ru./A" = {
      ttl     = 3600
      records = ["95.163.101.9"]
    }
    "www.deus.rpg.ru./A" = {
      ttl     = 3600
      records = ["109.95.212.27"]
    }
    "www.rpg.ru./A" = {
      ttl     = 3600
      records = ["176.53.231.74"]
    }
    "xvi.rpg.ru./A" = {
      ttl     = 3600
      records = ["95.163.101.9"]
    }
  }
}
