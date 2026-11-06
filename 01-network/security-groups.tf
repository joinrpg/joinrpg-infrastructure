# Группу default создаёт OpenStack. Здесь управляем только её существующими правилами,
# саму группу и назначения на порты под управление Terraform не забираем.
data "openstack_networking_secgroup_v2" "default" {
  name      = "default"
  tenant_id = local.project_id
}

resource "openstack_networking_secgroup_rule_v2" "default" {
  for_each = local.default_security_group_rules

  security_group_id = data.openstack_networking_secgroup_v2.default.id
  direction         = each.value.direction
  ethertype         = each.value.ethertype
  remote_group_id   = each.value.self ? data.openstack_networking_secgroup_v2.default.id : null

  # Протокол и порты не ограничены. У правил any в API также не задан источник
  # remote_ip_prefix/remote_group_id — сохраняем именно это состояние.
}
