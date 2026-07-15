locals {
  parts = compact([
    var.prefix,
    var.use_hex_id ? random_id.this[0].hex : random_pet.this[0].id,
    var.suffix,
  ])

  name = join(var.separator, local.parts)
}

resource "random_pet" "this" {
  count     = var.use_hex_id ? 0 : 1
  length    = var.word_count
  separator = var.separator
  keepers   = var.keepers
}

resource "random_id" "this" {
  count       = var.use_hex_id ? 1 : 0
  byte_length = var.id_byte_length
  keepers     = var.keepers
}
