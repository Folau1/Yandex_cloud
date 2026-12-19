output "public_ip" {
  description = "Внешний адрес для подключения по SSH"
  value       = yandex_compute_instance.public.network_interface[0].nat_ip_address
}

output "private_ip" {
  description = "Внутренний адрес для SSH через публичную ВМ"
  value       = yandex_compute_instance.private.network_interface[0].ip_address
}

output "nat_ip" {
  description = "Внешний адрес для сравнения с результатом curl на приватной ВМ"
  value       = yandex_compute_instance.nat.network_interface[0].nat_ip_address
}

output "private_subnet_id" {
  value = yandex_vpc_subnet.private.id
}

output "route_table_id" {
  value = yandex_vpc_route_table.private.id
}
