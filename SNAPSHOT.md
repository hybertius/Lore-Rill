# L.O.R.E. Rill — snapshot of the Cairns, 2026-12-28 (second export)

A **rill** is a connection between a visitor and a harbour. This folder is one:
a single place the whole Cairns can be carried to, assembled from what is
already published rather than from anyone's working tree.

This folder is **not a git repository** and holds no `.git` directory. It is
content, exported from the published branches of seven GitHub repositories.
Re-exported 2026-12-28 after Harbour push `2092bb4`, the byte-rule mint and
Bird's weather.

## What is in here

| Folder | GitHub repository | Branch | Commit | Files | Size |
|---|---|---|---|---|---|
| `lore-cairns` | `https://github.com/hybertius/lore-cairns` | `main` | `3be6b5d1` | 183 | 4.2M |
| `L.O.R.E-Cairns-Gallery` | `https://github.com/hybertius/L.O.R.E-Cairns-Gallery` | `main` | `505f731f` | 143 | 37M |
| `L.O.R.E-Cairns-Wiki` | `https://github.com/hybertius/L.O.R.E-Cairns-Wiki` | `main` | `098eb87d` | 124 | 2.1M |
| `L.O.R.E-Harbour` | `https://github.com/hybertius/L.O.R.E-Harbour` | `main` | `06c616a0` | 145 | 842K |
| `Acta-Diurna` | `https://github.com/hybertius/Acta-Diurna` | `master` | `f00a46a2` | 158 | 34M |
| `Acta-Diurnas` | `https://github.com/hybertius/Acta-Diurnas` | `master` | `0890c33e` | 156 | 34M |
| `Acta-Three` | `https://github.com/hybertius/Acta-Three` | `master` | `aaa255bb` | 161 | 34M |

1070 files across the seven exports, about 145M, re-exported 2026-12-28 after
Acta-Three `aaa255b` and Harbour `06c616a`. The repository adds
`packaging/Lore-Rill.iss`, the three winget manifests under `packaging/winget/`,
this file, and `.gitignore`.

## How it was made

Each branch was fetched from `origin`, then exported with
`git archive origin/<branch> | tar -x` into the folder above. Nothing was
copied out of a working tree, so the bundle carries exactly what the world can
already see — file-for-file parity was checked against
`git ls-tree -r origin/<branch>` for all seven (183/143/124/145/158/156/161,
all matching). No working docs (`docs/Coworking Docs/`), no `scratch/`, no keys.

## Verification, run from this folder alone

The Harbour stack in here was walked offline with the bundle's own
`tools/harbour-verify.mjs`, trusting only the bundle's
`harbour-public-keys.json`. No network, no git, no server.

- chain links: **60**, order intact from genesis, head
  `535096fb34042f635eb0d31352a5735190d719828afc3cc7cf0e8e4aa279bd9b`
- `verifyStampChain` → **`ok: true`**, count 60
- ticket files 60, weather files 60 (001–060)
- readings: **50 ticketFileBytes (011–060)**, **10 canonicalProjection (001–010)**,
  0 unmatched — `recognizeTicket` gives 011 → position 11 / `ticketFileBytes`,
  010 → position 10 / `canonicalProjection`
- chain file sha256 `a302010f013d2309d82ae49bae1bd05f7006327a1cbb63718ce33ed0a4a9e3bc`,
  byte-identical to the published blob

## Note on the digest rule (the old defect, and where it now stands)

The first ten stamps (001–010) hash the canonical projection (`serializeTicket`,
compact JSON of the five fields), not the shipped file bytes. From stamp 011
onward, minted under the carry decision, each chain link hashes the exact text
written to disk, so `sha256sum` of the ticket file equals its `contentSha256`.
The Harbour's `.gitattributes` pins `tickets/*.json` and `harbour.chain.json`
`-text`; weather files are deliberately not pinned and not hashed.

## Read this before working in here

These are dated copies, not the live repositories. A session opened in this
folder loads these `AGENTS.md` files as instructions, and some of their
statements are superseded in the live repos. Treat this tree as a museum shelf:
read from it, do not edit into it, and never take its statements about current
state as fresh.

## Packaged — release, installer, manifest

- **Release:** `https://github.com/hybertius/Lore-Rill/releases/tag/v2026.12.28`,
  title `Lore-Rill`.
- **Asset:** `Lore-Rill-Setup-2026.12.28.exe`, built with Inno Setup 6.7.3 from
  `packaging/Lore-Rill.iss`. Installs files only to `%APPDATA%\Lore-Rill`,
  per-user, no UAC, no MCP registration, no config edits; uninstall removes only
  what it installed.
- **sha256:** `68bf379c36948a0cade61846901954018eec62c2c5b2ec33923a188b08f82149`
- **Manifest:** the three files under `packaging/winget/` (`Hybertius.Lore-Rill`,
  version `2026.12.28`, `InstallerType: inno`, `Scope: user`). Hand-written because
  `wingetcreate` refuses a non-interactive terminal. `winget validate` reported
  success; `winget install --manifest .` downloaded the release asset, verified the
  hash and installed; the uninstall test removed the whole tree, its directories
  included.
- **Three cuts of the same version, each for a reason.** The asset has been rebuilt
  twice after its first upload, and the digests are recorded so nobody mistakes a
  replacement for tampering:
  1. `4e6da97db28b0c7f05c90b029b0b69d166b79d9cfa365354343123bb34d15a63` — first
     build, exported Acta-Three at `91e6f2c7`, whose `AGENTS.md` still described the
     local push guard's internals: its file, its set names, its literal permission
     tokens, and one line that worked against the scan.
  2. `391c546f434711e6dadbe354f7eb747ff0489f7d4888fdb1ef2156ce0bd34c0d` — after that
     text was withdrawn upstream in Acta-Three `aaa255b`. Shipping it inside a
     distributable installer would have published exactly what had just been
     unpublished, and the catalog would have carried it further.
  3. `68bf379c36948a0cade61846901954018eec62c2c5b2ec33923a188b08f82149` — current,
     after Harbour `06c616a` derived the keeper paths in `tools/selftest.mjs` instead
     of hard-coding them, which took the keeper's machine layout out of a file this
     dist ships.
- **The package is not signed — yet.** That is Sloth's choice, stated in the
  release text. Windows will prompt on first run because there is no signature and
  no download history; the prompt is the unsigned state, not tampering.

Acceptance test, unchanged: **uninstall the door, verify the room stands.**
The `microsoft/winget-pkgs` catalog submission stays a separate keeper decision.
