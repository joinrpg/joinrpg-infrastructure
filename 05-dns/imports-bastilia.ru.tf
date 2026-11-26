# Импорт существующих CNAME после исключения прежних DNAME из state.
import {
  for_each = toset([
    "badgame.bastilia.ru./CNAME",
    "blackcity.bastilia.ru./CNAME",
    "bsg.bastilia.ru./CNAME",
    "coldwar.bastilia.ru./CNAME",
    "dostoevsky.bastilia.ru./CNAME",
    "ftp.bastilia.ru./CNAME",
    "honor.bastilia.ru./CNAME",
    "ice.bastilia.ru./CNAME",
    "krynn.bastilia.ru./CNAME",
    "led.bastilia.ru./CNAME",
    "leo.bastilia.ru./CNAME",
    "lost.bastilia.ru./CNAME",
    "mail.bastilia.ru./CNAME",
    "old.bastilia.ru./CNAME",
    "poselok.bastilia.ru./CNAME",
    "sites.bastilia.ru./CNAME",
    "static.rating.bastilia.ru./CNAME",
    "wheel.bastilia.ru./CNAME",
  ])

  to = selectel_domains_rrset_v2.records[each.value]
  id = "bastilia.ru./${each.value}"
}
