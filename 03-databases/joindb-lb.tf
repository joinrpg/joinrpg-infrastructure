# Балансировщиком, публичным IP и слушателями 80/443 управляет Kubernetes.
# Terraform управляет только отдельными ручными цепочками joindb-*.
data "openstack_lb_loadbalancer_v2" "k8s" {
  name = "kube_service_joinrpg_traefik_traefik"
}

resource "openstack_lb_listener_v2" "joindb" {
  for_each = local.joindb_services

  name            = "joindb-${each.key}"
  loadbalancer_id = data.openstack_lb_loadbalancer_v2.k8s.id
  protocol        = "TCP"
  protocol_port   = each.value.listener_port
  admin_state_up  = true
  allowed_cidrs   = local.joindb_allowed_cidrs

  connection_limit       = -1
  timeout_client_data    = 3600000 # мс
  timeout_member_connect = 5000    # мс
  timeout_member_data    = 3600000 # мс
  timeout_tcp_inspect    = 0

  # G173: облачный контроллер удаляет чужие слушатели без тегов.
  tags = ["joindb-manual"]

  lifecycle {
    prevent_destroy = true
  }
}

resource "openstack_lb_pool_v2" "joindb" {
  for_each = local.joindb_services

  name           = "joindb-${each.key}"
  listener_id    = openstack_lb_listener_v2.joindb[each.key].id
  protocol       = "TCP"
  lb_method      = "ROUND_ROBIN"
  admin_state_up = true
  tls_enabled    = false

  lifecycle {
    prevent_destroy = true
  }
}

resource "openstack_lb_member_v2" "joindb" {
  for_each = local.joindb_services

  name           = each.value.member_name
  pool_id        = openstack_lb_pool_v2.joindb[each.key].id
  subnet_id      = data.openstack_networking_subnet_v2.subnet.id
  address        = each.value.backend_address
  protocol_port  = each.value.backend_port
  weight         = 1
  backup         = false
  admin_state_up = true

  # address и protocol_port пересоздают member. Перед сменой мастера PostgreSQL
  # отдельно согласовать замену backend и проверить доступность нового адреса.
  lifecycle {
    prevent_destroy = true
  }
}

resource "openstack_lb_monitor_v2" "joindb" {
  for_each = local.joindb_services

  name             = "joindb-${each.key}"
  pool_id          = openstack_lb_pool_v2.joindb[each.key].id
  type             = "TCP"
  delay            = 10
  timeout          = 5
  max_retries      = 3
  max_retries_down = 3
  admin_state_up   = true

  lifecycle {
    prevent_destroy = true
  }
}
