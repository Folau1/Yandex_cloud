data "yandex_compute_image" "ubuntu" {
  family = "ubuntu-2204-lts"
}

locals {
  ssh_metadata = {
    ssh-keys = "ubuntu:${trimspace(var.ssh_public_key)}"
  }
}

# Образ NAT из условия задания уже содержит правила трансляции адресов.
resource "yandex_compute_instance" "nat" {
  name        = "hw151-nat"
  hostname    = "hw151-nat"
  platform_id = "standard-v3"
  zone        = var.zone

  resources {
    cores         = 2
    memory        = 2
    core_fraction = 20
  }

  boot_disk {
    auto_delete = true
    initialize_params {
      image_id = "fd80mrhj8fl2oe87o4e1"
      type     = "network-hdd"
      size     = 15
    }
  }

  network_interface {
    subnet_id          = yandex_vpc_subnet.public.id
    ip_address         = local.nat_ip
    nat                = true
    security_group_ids = [yandex_vpc_security_group.nat.id]
  }

  metadata = local.ssh_metadata
}

resource "yandex_compute_instance" "public" {
  name        = "hw151-public"
  hostname    = "hw151-public"
  platform_id = "standard-v3"
  zone        = var.zone

  resources {
    cores         = 2
    memory        = 2
    core_fraction = 20
  }

  boot_disk {
    auto_delete = true
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu.id
      type     = "network-hdd"
      size     = 15
    }
  }

  network_interface {
    subnet_id          = yandex_vpc_subnet.public.id
    ip_address         = local.public_ip
    nat                = true
    security_group_ids = [yandex_vpc_security_group.public.id]
  }

  metadata = local.ssh_metadata
}

resource "yandex_compute_instance" "private" {
  name        = "hw151-private"
  hostname    = "hw151-private"
  platform_id = "standard-v3"
  zone        = var.zone

  resources {
    cores         = 2
    memory        = 2
    core_fraction = 20
  }

  boot_disk {
    auto_delete = true
    initialize_params {
      image_id = data.yandex_compute_image.ubuntu.id
      type     = "network-hdd"
      size     = 15
    }
  }

  network_interface {
    subnet_id          = yandex_vpc_subnet.private.id
    ip_address         = local.private_ip
    nat                = false
    security_group_ids = [yandex_vpc_security_group.private.id]
  }

  metadata = local.ssh_metadata
}
