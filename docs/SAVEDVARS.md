# SavedVariables

## Server-scoped account settings

Always pass `GetWorldName()` as the ZO_SavedVars namespace so NA / EU / PTS do not overwrite each other:

```lua
SAT.db = ZO_SavedVars:NewAccountWide(
    SAT.SV_NAME,
    SAT.SV_VERSION,
    GetWorldName(),
    defaults
)
```

Create SavedVariables only inside `EVENT_ADD_ON_LOADED` (see `src/Init.lua`).

## Naming

- `## SavedVariables:` must be globally unique — prefix with the addon name (`SolaegisAddonTemplateSettings`).
- Keep `SAT.SV_NAME` in Core in sync with the manifest.

## Per-character data

Store character-specific fields **inside** the account-wide table:

```lua
SAT.db.perCharacterData[tostring(GetCurrentCharacterId())] = { ... }
SAT.charData = SAT.db.perCharacterData[characterId]
```

Do **not** put `perCharacterData` in Defaults as something that reset should wipe. `SAT.ResetSettings` preserves that table.

## Schema migration (optional advanced)

When you bump settings shape:

1. Increase `SAT.SV_VERSION` / a `settingsSchemaVersion` field.
2. Migrate from the **previous** version only via sequential steps (`N-1 → N`).
3. Greenfield installs already have current defaults — skip migration.

Document product-specific steps in your addon; this template ships greenfield `SV_VERSION = 1` only.
