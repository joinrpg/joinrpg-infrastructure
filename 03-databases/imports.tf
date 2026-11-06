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
