# Внешние SSH-подключения только с адреса администратора.
resource "yandex_vpc_security_group" "public" {
  name       = "hw151-public-sg"
  network_id = yandex_vpc_network.lab.id

  ingress {
    protocol       = "TCP"
    port           = 22
    v4_cidr_blocks = ["${var.admin_ipv4}/32"]
  }

  egress {
    protocol       = "ANY"
    v4_cidr_blocks = ["0.0.0.0/0"]
  }
}

# Вход на приватную ВМ только по SSH с внутреннего адреса публичной ВМ.
resource "yandex_vpc_security_group" "private" {
  name       = "hw151-private-sg"
  network_id = yandex_vpc_network.lab.id

  ingress {
    protocol       = "TCP"
    port           = 22
    v4_cidr_blocks = ["${local.public_ip}/32"]
  }

  egress {
    protocol       = "ANY"
    v4_cidr_blocks = ["0.0.0.0/0"]
  }
}

# Правило использует CIDR, чтобы не создать циклическую зависимость
# между NAT, таблицей маршрутизации и приватной подсетью.
resource "yandex_vpc_security_group" "nat" {
  name       = "hw151-nat-sg"
  network_id = yandex_vpc_network.lab.id

  ingress {
    protocol       = "ANY"
    v4_cidr_blocks = [local.private_cidr]
  }

  egress {
    protocol       = "ANY"
    v4_cidr_blocks = ["0.0.0.0/0"]
  }
}
