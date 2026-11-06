# Существующие правила default: импорт без изменения доступа и назначений группы.
import {
  to = openstack_networking_secgroup_rule_v2.default["ingress-ipv4-any"]
  id = "5060f73d-1759-4e8a-842c-d7117c76e00e"
}

import {
  to = openstack_networking_secgroup_rule_v2.default["ingress-ipv6-any"]
  id = "e28c16a7-8c29-4ef2-9add-fbeb691a4769"
}

import {
  to = openstack_networking_secgroup_rule_v2.default["ingress-ipv4-self"]
  id = "c69a5e07-d892-4eec-905c-c65ab082ab3f"
}

import {
  to = openstack_networking_secgroup_rule_v2.default["ingress-ipv6-self"]
  id = "21e8e475-5b38-42d0-a5c7-d7577780baa7"
}

import {
  to = openstack_networking_secgroup_rule_v2.default["egress-ipv4-any"]
  id = "77b938d2-1a22-41a0-b1fa-d4cdff5a4d70"
}

import {
  to = openstack_networking_secgroup_rule_v2.default["egress-ipv6-any"]
  id = "76b485d5-458a-44d3-803f-3fe71e5eb38f"
}
