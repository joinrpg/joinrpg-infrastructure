# Записи созданы в панели до появления в коде. Блоки import забирают их в состояние
# при первом apply; после него файл можно удалить.
# Для импорта провайдеру selectel нужны переменные окружения OS_DOMAIN_NAME, INFRA_PROJECT_ID
# и INFRA_REGION=ru-1.
import {
  to = selectel_domains_rrset_v2.records["avatars.joinrpg.ru./A"]
  id = "joinrpg.ru./avatars.joinrpg.ru./A"
}

import {
  to = selectel_domains_rrset_v2.records["avatars.dev.joinrpg.ru./A"]
  id = "joinrpg.ru./avatars.dev.joinrpg.ru./A"
}

import {
  to = selectel_domains_rrset_v2.records["docs.joinrpg.ru./A"]
  id = "joinrpg.ru./docs.joinrpg.ru./A"
}

import {
  to = selectel_domains_rrset_v2.records["docs.dev.joinrpg.ru./A"]
  id = "joinrpg.ru./docs.dev.joinrpg.ru./A"
}

import {
  to = selectel_domains_rrset_v2.records["www.joinrpg.ru./A"]
  id = "joinrpg.ru./www.joinrpg.ru./A"
}

import {
  to = selectel_domains_rrset_v2.records["external-images.larp-handbook.ru./CNAME"]
  id = "larp-handbook.ru./external-images.larp-handbook.ru./CNAME"
}

# Существующая CNAME заменяет DNAME, удалённую в панели. Перед планом нужно убрать
# из состояния только старый адрес records["kievrus.bastilia.ru./DNAME"].
import {
  to = selectel_domains_rrset_v2.records["kievrus.bastilia.ru./CNAME"]
  id = "bastilia.ru./kievrus.bastilia.ru./CNAME"
}
