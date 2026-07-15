variable "prefix" {
  description = "Optional prefix prepended to the generated name (e.g. an environment tag)."
  type        = string
  default     = ""
}

variable "suffix" {
  description = "Optional suffix appended after the random portion."
  type        = string
  default     = ""
}

variable "separator" {
  description = "Separator inserted between prefix, random portion, and suffix."
  type        = string
  default     = "-"
}

variable "use_hex_id" {
  description = "If true, generates a random hex ID instead of a pet-style word name."
  type        = bool
  default     = false
}

variable "word_count" {
  description = "Number of words to generate when use_hex_id is false. Must be >= 1."
  type        = number
  default     = 2

  validation {
    condition     = var.word_count >= 1 && var.word_count <= 5
    error_message = "word_count must be between 1 and 5."
  }
}

variable "id_byte_length" {
  description = "Byte length for the random hex ID when use_hex_id is true."
  type        = number
  default     = 4

  validation {
    condition     = var.id_byte_length >= 1 && var.id_byte_length <= 16
    error_message = "id_byte_length must be between 1 and 16."
  }
}

variable "keepers" {
  description = "Arbitrary map that, when changed, forces a new random value to be generated."
  type        = map(string)
  default     = {}
}
