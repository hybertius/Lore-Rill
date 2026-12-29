# L.O.R.E. Rill — snapshot of the Cairns, 2026-12-29

A **rill** is a connection between a visitor and a harbour. This folder is one:
a single place the whole Cairns can be carried to, assembled from what is
already published rather than from anyone's working tree.

The installed copy of this bundle is **not a git repository** — it is content,
exported from the published branches of seven GitHub repositories. (The folder you
are reading in *is* the dist repository that carries them; the installed tree is
not.) Re-exported five times as the Harbour moved — four times on 2026-12-28 (the
byte-rule mint, Bird's weather, the withdrawal of the local guard's coordinates from
published text, and a hundred stamps) and once on 2026-12-29 (the Plupp Anchors and
the declared door). Every cut is listed under `Packaged` with its digest, so a
replaced asset reads as a correction rather than as tampering.

## What is in here

| Folder | GitHub repository | Branch | Commit | Files | Size |
|---|---|---|---|---|---|
| `lore-cairns` | `https://github.com/hybertius/lore-cairns` | `main` | `3be6b5d1` | 183 | 4.2M |
| `L.O.R.E-Cairns-Gallery` | `https://github.com/hybertius/L.O.R.E-Cairns-Gallery` | `main` | `505f731f` | 143 | 37M |
| `L.O.R.E-Cairns-Wiki` | `https://github.com/hybertius/L.O.R.E-Cairns-Wiki` | `main` | `098eb87d` | 124 | 2.1M |
| `L.O.R.E-Harbour` | `https://github.com/hybertius/L.O.R.E-Harbour` | `main` | `09b1dff5` | 256 | 1.5M |
| `Acta-Diurna` | `https://github.com/hybertius/Acta-Diurna` | `master` | `f00a46a2` | 158 | 34M |
| `Acta-Diurnas` | `https://github.com/hybertius/Acta-Diurnas` | `master` | `0890c33e` | 156 | 34M |
| `Acta-Three` | `https://github.com/hybertius/Acta-Three` | `master` | `aaa255bb` | 161 | 34M |

1181 files across the seven exports, about 147M, re-exported 2026-12-29 after
Harbour `09b1dff`. The repository adds `packaging/Lore-Rill.iss`, the three winget
manifests under `packaging/winget/`, this file, and `.gitignore`.

## How it was made

Each branch was fetched from `origin`, then exported with
`git archive origin/<branch> | tar -x` into the folder above. Nothing was
copied out of a working tree, so the bundle carries exactly what the world can
already see — file-for-file parity was checked against
`git ls-tree -r origin/<branch>` for all seven (183/143/124/256/158/156/161, all
matching). No working notes — those live in a folder beside the repositories, inside
no repository at all — no `scratch/`, no keys.

## Verification, run from this folder alone

The Harbour stack in here was walked offline with the bundle's own
`tools/harbour-verify.mjs`, trusting only the bundle's
`harbour-public-keys.json`. No network, no git, no server.

- chain links: **110**, order intact from genesis, head
  `b41d6e902813ed29b56d0ad90f37be7caeb1dc37249307cae2b8aae96cdb9560`
- `verifyStampChain` → **`ok: true`**, count 110
- ticket files 110, weather files 110 (001–110)
- readings: **100 ticketFileBytes**, **10 canonicalProjection (001–010)**,
  0 unmatched — `recognizeTicket` gives paper 001 → entry position 1 /
  `canonicalProjection` with its Plupp Anchor listed at 101 / `ticketFileBytes`
  (`plupp-001`); paper 011 → position 11 / `ticketFileBytes`
- chain file sha256 `3769212a438ee9b4ca6a96e6dc004ee85e5f938975aa48dc3d4d3fb68a7da9a2`,
  byte-identical to the published blob
- weather corpora are versioned: 60 papers name `bird-weather-10-2026-12-28` and
  50 name `bird-weather-16-2026-12-28`, each recomputable under the corpus it
  names, and every one carries the belonging line
- `mcp/door.mjs` starts from the installed copy with no stack configured and answers
  honestly; `.mcp.json` ships beside it as the declared register — read from the
  tree, never registered by the installer

## Note on the digest rule (the old defect, and where it now stands)

The first ten stamps (001–010) hash the canonical projection (`serializeTicket`,
compact JSON of the five fields), not the shipped file bytes. From stamp 011
onward, minted under the carry decision, each chain link hashes the exact text
written to disk, so `sha256sum` of the ticket file equals its `contentSha256`.
The Harbour's `.gitattributes` pins `tickets/*.json` and `harbour.chain.json`
`-text`; weather files are deliberately not pinned and not hashed. Since 2026-12-29
the first ten papers also have byte-rule re-records — the Plupp Anchors at 101–110 —
so a plain `sha256sum` matches the chain for every ticket in this bundle; the entries
of 001–010 stay their first recordings.

## Read this before working in here

These are dated copies, not the live repositories. A session opened in this
folder loads these `AGENTS.md` files as instructions, and some of their
statements are superseded in the live repos. Treat this tree as a museum shelf:
read from it, do not edit into it, and never take its statements about current
state as fresh.

## Packaged — release, installer, manifest

- **Release:** `https://github.com/hybertius/Lore-Rill/releases/tag/v2026.12.29`,
  title `Lore-Rill`.
- **Asset:** `Lore-Rill-Setup-2026.12.29.exe`, built with Inno Setup 6.7.3 from
  `packaging/Lore-Rill.iss`. Installs files only to `%APPDATA%\Lore-Rill`,
  per-user, no UAC, no MCP registration, no config edits; uninstall removes only
  what it installed. The harbour's declared `.mcp.json` ships inside as a file —
  a register, not an action.
- **sha256:** `ec9360e8185eef7865060d38a8b825a4188448d83e593a03db4e20763caff38e`
- **Manifest:** the three files under `packaging/winget/` (`Hybertius.Lore-Rill`,
  version `2026.12.29`, `InstallerType: inno`, `Scope: user`). Hand-written because
  `wingetcreate` refuses a non-interactive terminal. `winget validate` reported
  success; `winget install --manifest .` downloaded the release asset, verified the
  hash and installed; the installed copy walks the 110-link stack offline; the
  uninstall test from the fifth cut removed the whole tree, its directories
  included.
- **Six cuts, each for a reason.** The first five rebuilt `v2026.12.28` after its
  first upload; the sixth is the new version. Every superseded digest stays recorded,
  so a replacement reads as a correction rather than as tampering:
  1. `4e6da97db28b0c7f05c90b029b0b69d166b79d9cfa365354343123bb34d15a63` — first
     build, exported Acta-Three at `91e6f2c7`, whose `AGENTS.md` still described the
     local push guard's internals: its file, its set names, its literal permission
     tokens, and one line that worked against the scan.
  2. `391c546f434711e6dadbe354f7eb747ff0489f7d4888fdb1ef2156ce0bd34c0d` — after that
     text was withdrawn upstream in Acta-Three `aaa255b`. Shipping it inside a
     distributable installer would have published exactly what had just been
     unpublished, and the catalog would have carried it further.
  3. `68bf379c36948a0cade61846901954018eec62c2c5b2ec33923a188b08f82149` — after
     Harbour `06c616a` derived the keeper paths in `tools/selftest.mjs` instead of
     hard-coding them, which took the keeper's machine layout out of a file this dist
     ships.
  4. not uploaded — a `write-weather --force` run re-derived all hundred papers under
     the newest corpus, which would have moved 45 of the sixty onto a different
     sentence. Caught in its own output, restored from git, and the tool fixed so
     `--force` keeps a paper on the corpus it names. Regression-checked at
     `tools/test-byte-rule-weather.mjs` W1–W3.
  5. `ba4fd3b4322bfb1dc2e3b6c00371d47787bbe8408b6d2fcc31f33516ff9da495` — superseded
     by the sixth cut. Harbour `38d1fd4`: a hundred stamps and a hundred weather
     papers, the corpora
     versioned, the belonging line in every wrapper, the walk page corrected for the
     `node`-not-on-`PATH` case a visitor's machine actually showed, and the local
     guard's coordinates gone from the documents as well as the front door.
  6. `ec9360e8185eef7865060d38a8b825a4188448d83e593a03db4e20763caff38e` — current,
     cut as **v2026.12.29**. Harbour `09b1dff`: the Plupp Anchors (101–110 — every
     first-ten paper home-verifiable by plain file hash, entries unmoved), the
     holder's page and optional CLI, the declared door (`.mcp.json`, the house
     register), and the Pages front door in the harbour repository. The other six
     exports are byte-unchanged from the fifth cut.
- **The package is not signed — yet.** That is Sloth's choice, stated in the
  release text. Windows will prompt on first run because there is no signature and
  no download history; the prompt is the unsigned state, not tampering.

Acceptance test, unchanged: **uninstall the door, verify the room stands.**
The `microsoft/winget-pkgs` catalog submission stays a separate keeper decision.
