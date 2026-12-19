locals {
  public_cidr  = "192.168.10.0/24"
  private_cidr = "192.168.20.0/24"
  public_ip    = "192.168.10.10"
  private_ip   = "192.168.20.10"
  nat_ip       = "192.168.10.254"
}

resource "yandex_vpc_network" "lab" {
  name = "hw151-network"
}

resource "yandex_vpc_subnet" "public" {
  name           = "public"
  zone           = var.zone
  network_id     = yandex_vpc_network.lab.id
  v4_cidr_blocks = [local.public_cidr]
}

resource "yandex_vpc_route_table" "private" {
  name       = "hw151-private-route"
  network_id = yandex_vpc_network.lab.id

  static_route {
    destination_prefix = "0.0.0.0/0"
    next_hop_address   = yandex_compute_instance.nat.network_interface[0].ip_address
  }
}

# Маршрут через NAT применяется только к приватной подсети.
resource "yandex_vpc_subnet" "private" {
  name           = "private"
  zone           = var.zone
  network_id     = yandex_vpc_network.lab.id
  v4_cidr_blocks = [local.private_cidr]
  route_table_id = yandex_vpc_route_table.private.id
}
