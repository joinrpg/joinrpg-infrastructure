# Правила созданы в панели до появления в коде. Импорт сохраняет текущий доступ,
# включая разрешение всех TCP-портов с 5.8.59.2/32.
import {
  to = openstack_networking_secgroup_rule_v2.mssql_ingress["tcp-5-8-59-2"]
  id = "593ff3eb-a390-4fcc-a031-8133c6b4ddba"
}

import {
  to = openstack_networking_secgroup_rule_v2.mssql_ingress["mssql-vpn"]
  id = "e41e5a44-6950-48ce-ab16-d80a4fdd96dc"
}

# Существующие ручные цепочки joindb-*. Балансировщик и ресурсы Kubernetes не импортируем.
import {
  for_each = {
    mssql = "b11de673-e9e7-438c-8c25-82cd9152f18e"
    psql  = "e31bfaa3-6d72-4495-b78f-5bfa33b78cd7"
    ssh   = "eca44c96-6641-4f15-b2db-79838780f369"
  }

  to = openstack_lb_listener_v2.joindb[each.key]
  id = each.value
}

import {
  for_each = {
    mssql = "8ca2c5a7-a9fa-46ff-8ae6-9e4a653d165d"
    psql  = "92ffda7b-803d-496c-bf8f-c91df9584017"
    ssh   = "02c71c5a-b5c7-4e91-aaf1-0c851f0ebe14"
  }

  to = openstack_lb_pool_v2.joindb[each.key]
  id = each.value
}

import {
  for_each = {
    mssql = "8ca2c5a7-a9fa-46ff-8ae6-9e4a653d165d/5131c261-3723-4e20-b307-b25a0b3c02e7"
    psql  = "92ffda7b-803d-496c-bf8f-c91df9584017/7cf14497-ad41-4f6a-8a72-c32a64c3d73e"
    ssh   = "02c71c5a-b5c7-4e91-aaf1-0c851f0ebe14/78a84417-bfe0-4218-9139-55b4a98694c4"
  }

  to = openstack_lb_member_v2.joindb[each.key]
  id = each.value
}

import {
  for_each = {
    mssql = "b920d689-b08b-4c28-b60a-65dcb7dc12ee"
    psql  = "bc0f7b21-e4a2-4b96-8c69-735fa457d57c"
    ssh   = "e6893881-2c43-41e4-a1ed-2fc442919923"
  }

  to = openstack_lb_monitor_v2.joindb[each.key]
  id = each.value
}
