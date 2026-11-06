# Принимаем существующую зону и её записи без изменения DNS.
# Список импорта зафиксирован: новые записи из local.rpg_ru создаются обычным apply.
# После успешного импорта этот файл можно удалить.
import {
  to = selectel_domains_zone_v2.zones["rpg.ru."]
  id = "rpg.ru."
}

import {
  for_each = toset([
    "*.rpg.ru./A",
    "16.rpg.ru./A",
    "1905.rpg.ru./A",
    "1905.rpg.ru./MX",
    "4gt67l6l66gh.rpg.ru./CNAME",
    "apocryph.rpg.ru./CNAME",
    "articles.rpg.ru./A",
    "billing.rpg.ru./A",
    "blackcompany.rpg.ru./A",
    "blackcompany.rpg.ru./MX",
    "bugs.rpg.ru./A",
    "calendar.rpg.ru./A",
    "code.rpg.ru./A",
    "comcon.rpg.ru./A",
    "deus.rpg.ru./A",
    "deus.rpg.ru./MX",
    "deus.rpg.ru./TXT",
    "dreams.rpg.ru./A",
    "drill.rpg.ru./A",
    "em300078.mirrorland.rpg.ru./CNAME",
    "forum.rpg.ru./A",
    "future.rpg.ru./A",
    "greece.rpg.ru./A",
    "japan.rpg.ru./NS",
    "jerusalem.rpg.ru./MX",
    "jerusalem.rpg.ru./NS",
    "lib.rpg.ru./A",
    "lib.rpg.ru./MX",
    "link.mirrorland.rpg.ru./CNAME",
    "links.rpg.ru./A",
    "mirkwood.rpg.ru./A",
    "mirrorland.rpg.ru./A",
    "new.rpg.ru./A",
    "new1905.rpg.ru./A",
    "newforum.rpg.ru./A",
    "nin.rpg.ru./A",
    "nn.rpg.ru./A",
    "ns.rpg.ru./A",
    "ns1.rpg.ru./A",
    "oh.rpg.ru./A",
    "old.rpg.ru./A",
    "rpg.ru./A",
    "rpg.ru./MX",
    "rpg.ru./TXT",
    "s300078._domainkey.mirrorland.rpg.ru./CNAME",
    "search.rpg.ru./A",
    "shatz.rpg.ru./A",
    "soft.rpg.ru./A",
    "tc.rpg.ru./A",
    "tc2.rpg.ru./NS",
    "tv.rpg.ru./A",
    "tv1.rpg.ru./A",
    "video.rpg.ru./A",
    "video1.rpg.ru./A",
    "we.rpg.ru./A",
    "wiki.rpg.ru./A",
    "www.deus.rpg.ru./A",
    "www.rpg.ru./A",
    "xvi.rpg.ru./A",
  ])

  to = selectel_domains_rrset_v2.records[each.value]
  id = "rpg.ru./${each.value}"
}
