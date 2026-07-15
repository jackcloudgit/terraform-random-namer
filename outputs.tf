output "name" {
  description = "Full assembled name: prefix + random portion + suffix, joined by separator."
  value       = local.name
}

output "random_part" {
  description = "Just the randomly generated portion (pet name or hex ID)."
  value       = var.use_hex_id ? random_id.this[0].hex : random_pet.this[0].id
}
