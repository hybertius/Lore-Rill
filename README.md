# L.O.R.E. Rill

A **rill** is a connection between a visitor and a harbour. This repository is one:
it carries the whole L.O.R.E. Cairns to a single folder, assembled from what is
already published rather than from anyone's working tree.

Nothing here is original work. Seven folders are exports of seven published
repositories, and the rest of this repository is the packaging that turns them into
one installable bundle.

- **Release and installer:** [v2026.12.29](https://github.com/hybertius/Lore-Rill/releases/tag/v2026.12.29)
- **The record of this cut** — pinned commits, digests, verification output, and the
  reason each of the six cuts happened: [SNAPSHOT.md](SNAPSHOT.md)

## Layout

| Folder | Source repository | What it is |
|---|---|---|
| [`lore-cairns`](lore-cairns/README.md) | `hybertius/lore-cairns` | The archive itself — the stones, in Markdown |
| [`L.O.R.E-Cairns-Gallery`](L.O.R.E-Cairns-Gallery/README.md) | `hybertius/L.O.R.E-Cairns-Gallery` | The visual surface |
| [`L.O.R.E-Cairns-Wiki`](L.O.R.E-Cairns-Wiki/README.md) | `hybertius/L.O.R.E-Cairns-Wiki` | The documentation site |
| [`L.O.R.E-Harbour`](L.O.R.E-Harbour/README.md) | `hybertius/L.O.R.E-Harbour` | The door and the tickets: 110 signed entry-tickets, their chain, and a holder-side verifier |
| [`Acta-Diurna`](Acta-Diurna/README.md) | `hybertius/Acta-Diurna` | The front door app — a quiet place in the day |
| [`Acta-Diurnas`](Acta-Diurnas/README.md) | `hybertius/Acta-Diurnas` | Free-running published copy of the same app |
| [`Acta-Three`](Acta-Three/README.md) | `hybertius/Acta-Three` | Published copy holding the master public log chain |

The repository's own files, on top of those exports:

- [`packaging/Lore-Rill.iss`](packaging/Lore-Rill.iss) — the Inno Setup script
- [`packaging/winget/`](packaging/winget) — the three winget manifests for
  `Hybertius.Lore-Rill`
- [`SNAPSHOT.md`](SNAPSHOT.md) — what was exported, from where, and how it was checked
- `.gitignore` — one line, for `_release/`

1181 files across the seven exports, six of the repository's own, 1187 tracked in all.

## What is *not* here

No submodules, no vendored dependencies, no build step. No working notes — those
live in a folder beside the repositories, inside no repository at all. No `scratch/`,
no keys. `_release/` holds the built installers locally and is gitignored.

**The installed copy is not a git repository.** It is content. This folder — the
dist repository — is the thing under version control.

## Installing

`Lore-Rill-Setup-2026.12.29.exe`, built with Inno Setup 6.7.3. It installs files
only, to `%APPDATA%\Lore-Rill`, per-user: no UAC, no PATH edits, no MCP
registration, no config edits. Uninstalling removes exactly what it installed.

The package is **not signed**, which is the keeper's stated choice. Windows prompts
on first run because there is no signature and no download history; that prompt is
the unsigned state, not tampering.

## Checking the bundle without installing it

The Harbour stack walks offline from this folder alone, trusting only the bundled
`harbour-public-keys.json` — no network, no git, no server. From the dist root:

```bash
node L.O.R.E-Harbour/tools/selftest.mjs
node L.O.R.E-Harbour/tools/check-ticket.mjs \
  L.O.R.E-Harbour/tickets/entry-ticket-001.json \
  --chain L.O.R.E-Harbour/harbour.chain.json \
  --keys L.O.R.E-Harbour/harbour-public-keys.json
```

The selftest walks the whole stack and ends `All checks passed.` The second command
reads one paper against the chain: 110 links, order intact from genesis. Every
ticket now has a byte-rule recording, so a plain `sha256sum` of the file matches the
chain — for papers 001–010 through the ten Plupp Anchors at 101–110, whose entries
sit beside the originals rather than replacing them. `tools/harbour-verify.mjs` is
the module underneath both, and holds no signing code. The
[holder's page](L.O.R.E-Harbour/viewer/index.html) does the same check in a browser,
opened straight from disk — for the machines where `node` is not on `PATH`. Current
output and the digest rule's history are in [SNAPSHOT.md](SNAPSHOT.md).

## Re-cutting

Each branch is fetched from its repository's `origin`, then exported:

```bash
git -C <source-repo> fetch origin
git -C <source-repo> archive origin/<branch> | tar -x -C <folder>
```

Nothing is copied out of a working tree, so the bundle carries exactly what the
world can already see. Parity is checked per export against
`git ls-tree -r origin/<branch>` before the cut is committed — file counts must
match the branch, not the tree someone was last editing. Then the installer is
built and the manifests and `SNAPSHOT.md` updated to its digest.

A superseded cut is never quietly replaced: its digest stays recorded under
`Packaged` in [SNAPSHOT.md](SNAPSHOT.md), so a replacement reads as a correction
rather than as tampering.

## Read this before working in here

These are dated copies, not the live repositories. A session opened in this folder
loads the seven bundled `AGENTS.md` files as instructions, and some of their
statements are superseded upstream. Treat this tree as a museum shelf: read from it,
do not edit into it, and never take its statements about current state as fresh.
