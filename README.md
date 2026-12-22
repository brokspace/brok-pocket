# brok-pocket

Starter project for **Pocket Contexts**: small, versioned topic contexts (a stack, a domain, a team practice) that
ship in a Brokspace shard, install with one command and join the workspace's Context Pack, search and MCP tools.
It also holds the `train-pocket` skill to create your own.

Needs brok 0.32 or newer, which installs context shards into one workspace (`brok shard install`), checks pockets
(`brok pocket check`) and reads them into Context Packs and search. See brok's
[Pocket Context guide](https://github.com/brokspace/brok/blob/main/docs/pocket-context.md).

## Why

A Context Pack (`brok pack`, `brok_pack`) already gathers code, decisions, conventions, risks and recent commits for
one task, from this workspace only. Stack-level knowledge (how we build REST APIs, data pipelines, LLM features)
has to be copied into every repository or kept as global memories that wrongly read as the user's own word.
A Pocket Context makes that knowledge installable, versioned, shareable on the Brokspace Hub (type Pocket Context, `brok shard search --type context`), bounded in size and clearly
marked as third-party in every pack.

## How it fits Brokspace

```text
Brokspace Hub (catalog, trust)                 workspace
  context shard  --brok shard install-->  .brokspace/shards/<shard>/contexts/<pocket>/{POCKET.md,items/*.md}
                                                   |
                       applies_to matches? --------+ (languages and files, fixed rules, no model)
                                                   v
  brok pack / brok_pack:  Decisions | Risks | Conventions | Code | Recent changes | Pocket contexts (<= 25%)
  brok search / brok memory search / MCP:  hits marked  pocket <shard>/<pocket>@<version>
```

- **Same format as memories**: items are Markdown with `title`, `kind` (`note`, `decision`, `fact`), `tags`
  (`constraint`, `convention`, `discovery`, `risk`, topics). See brok `docs/memory.md` and ADR 0027.
- **Never the user's word**: standing `suggestion` (or a new `installed` standing), cannot supersede anything outside
  its pocket, read only, quoted as data in packs, secrets masked.
- **Zero-config**: active when installed and `applies_to` matches; `brok.yml` can only turn a pocket off.
- **No permissions**: a contexts-only shard runs no process.

## Layout

```text
shard.json                      context shard manifest (skills + contexts)
contexts/<pocket>/POCKET.md     name, description, topics, applies_to, budget_tokens; summary body
contexts/<pocket>/items/*.md    knowledge items
contexts/<pocket>/pocket.json   compiled by `brok pocket build`: rebuild and commit it after a change
skills/train-pocket/            user-invoked skill: curate a pocket from a workspace
scripts/check.sh                static checks of the limits (no brok needed)
scripts/use-today.sh            for brok older than 0.32: copy a pocket into .brokspace-memory/
LICENSE                         MIT
```

Included pockets (dev environment): `fde`, `frontend-web`, `backend-services`, `ai-engineering`, `infra-cloud`,
`data-engineering`, `design-system`.

Security, review and design pockets (`secure-coding`, `threat-modeling`, `supply-chain-security`, `code-review`,
`security-review`, `api-design`, `system-design`) live in their own shard,
[brok-pocket-engineering](https://github.com/brokspace/brok-pocket-engineering), because a shard takes at most 10 pockets.

## Use

```sh
cd ~/code/orders-api
brok shard install https://github.com/brokspace/brok-pocket
brok shard info brok-pocket                       # which pockets apply to this workspace, and why
brok pack "add an endpoint to cancel an order"    # matching items land in "Pocket contexts"
```

A pocket is active when its `applies_to` matches the workspace; `pack.pockets.disabled` in `brok.yml` turns one off.

With brok older than 0.32, `scripts/use-today.sh add <pocket> <workspace>` copies a pocket's items into the
workspace's shared memories instead (`remove` takes them out again).

Create your own: follow the [tutorial](https://brokspace.org/docs/pocket-context-tutorial), or run `/train-pocket <topic>` in your coding agent (after `brok skill export`) or
`brok skill run train-pocket`, then `brok pocket build` and `scripts/check.sh`.

## Limits (checked by `brok pocket check` and `scripts/check.sh`)

| What | Limit |
|---|---|
| POCKET.md | 4 KiB |
| item | 8 KiB, kind `note`/`decision`/`fact`, no `brok_` keys |
| pocket | 64 KiB, 50 items, items within `budget_tokens` (default 1200, tokens = chars / 3) |
| content | no secret-like strings, no links that leave the pocket, no em-dashes |

## Roadmap

Tracked in the epic [brokspace/brok#612](https://github.com/brokspace/brok/issues/612) (Pocket Context and context
engine). The architecture is in brok's [`docs/architecture/`](https://github.com/brokspace/brok/tree/staging/docs/architecture).

## License

[MIT](LICENSE), like every Brokspace repository.
