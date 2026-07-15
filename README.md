# terraform-random-namer

Generates a consistent resource name in the form:

```
<prefix><sep><random-part><sep><suffix>
```

The random part is either a pet-style word name (default) or a random hex ID.
Useful for producing unique-but-readable names for cloud resources without
duplicating `random_pet` / `random_id` boilerplate in every root module.

## Usage

```hcl
module "app_name" {
  source  = "app.terraform.io/<YOUR-ORG>/random-namer/random"
  version = "~> 0.1"

  prefix     = "dev"
  suffix     = "app"
  word_count = 2
}

output "app_name" {
  value = module.app_name.name # e.g. dev-flying-otter-app
}
```

### Hex ID mode

```hcl
module "bucket_suffix" {
  source  = "app.terraform.io/<YOUR-ORG>/random-namer/random"
  version = "~> 0.1"

  prefix         = "logs"
  use_hex_id     = true
  id_byte_length = 4
}
```

## Inputs

| Name | Description | Type | Default |
|------|-------------|------|---------|
| `prefix` | Optional prefix. | `string` | `""` |
| `suffix` | Optional suffix. | `string` | `""` |
| `separator` | Separator between parts. | `string` | `"-"` |
| `use_hex_id` | Use `random_id` (hex) instead of `random_pet`. | `bool` | `false` |
| `word_count` | Number of pet-name words (1–5). | `number` | `2` |
| `id_byte_length` | Byte length for hex ID (1–16). | `number` | `4` |
| `keepers` | Map that, when changed, forces regeneration. | `map(string)` | `{}` |

## Outputs

| Name | Description |
|------|-------------|
| `name` | Full assembled name. |
| `random_part` | Just the random portion. |

## Requirements

- Terraform `>= 1.5.0`
- `hashicorp/random` `>= 3.6.0, < 4.0.0`
