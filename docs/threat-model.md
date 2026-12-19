# Threat model: Re: TeleVIP distribution, update and Premium channel

Written 2026-12-19 from the sources named in each line. Where it says a thing is absent or not set, it speaks of those sources alone. It covers what this repository and the public release channel expose; the module's own code (Premium gate, anti-theft, hooks) lives in the private source repository and is modelled there.

## scope

- In: this repository (`Dream1Works/Re-TeleVIP`), its releases and the `badges` branch; `latest.json` and `compat.json` as read by installed modules over GitHub and jsDelivr [README.md, "What it sends"]; the Xposed Modules Repository mirror `io.github.re_televip.televip` [NOTICE.md]; the repository's rulesets and workflows.
- Out: the module's source and build (private repo), the re-televip.cc Worker and its data (own zone, own thread), Telegram clients themselves, payment providers.

## system

- Purpose: the public home of a proprietary Vector/Xposed module whose source is not published [NOTICE.md]. The repository holds docs, the update pointer, the compatibility list and release APKs; it is the update channel for every installed copy.
- Parts:
  - Release APKs under GitHub Releases, named `TeleVip-<version>-release.apk` [README.md, "Install"; latest.json `apk`].
  - `latest.json`: current version, APK file name and SHA-256 [latest.json].
  - `compat.json`: per-client "ok" / "broken" versions, refreshed weekly [README.md; compat.json `checked`].
  - `badges` branch: `downloads.json`, rewritten daily by `download-count.yml` with a force-push using `GITHUB_TOKEN` (`permissions: contents: write`) [.github/workflows/download-count.yml].
  - `repo-checks.yml`: the shared "No AI traces and secrets" check [.github/workflows/repo-checks.yml].
  - Outside parties the module talks to: GitHub, jsDelivr (CDN of this repository), re-televip.cc (Premium pass check, active-users count, per-client badges) [README.md, "What it sends"].
- Trust: an installed module trusts whatever `main` says about the newest version and about which client versions work, and trusts a release asset whose SHA-256 matches `latest.json`. jsDelivr serves a cached copy of `main`, so it inherits the same trust and adds the CDN as a party.
- Built: releases are uploaded by the owner; the only automation in this repo is the badge job.

## adversaries

- Anyone on the internet: reads everything here; can open issues and PRs; can fork and re-upload the APK under another name (the NOTICE forbids it, which does not stop it) [NOTICE.md].
- A party that gains the owner's GitHub session or token: can publish a release, change `latest.json`, or push to `main` within what the rulesets allow (see facts).
- A party that gains a workflow token: the badge job's `GITHUB_TOKEN` has `contents: write` on the whole repository, not only `badges` [.github/workflows/download-count.yml].
- A CDN or network party between the module and GitHub/jsDelivr: can serve a stale or altered `latest.json`/`compat.json` to a module that does not pin or verify beyond TLS.
- A user of a repackaged or "modded" copy: the asset most at risk is the user's Telegram account and their payment, not this repository.
- Entry points: GitHub Releases, `main` (via PR or a bypass), the `badges` branch (force-pushed by automation), the Xposed Modules Repository mirror, issues and PR text (prompt-injection and link-bait surface for anyone automating triage).

## assets

- Integrity of the update pointer: `latest.json` (version, apk, sha256) [latest.json]. Boundary: the `main` rulesets (no force-push or delete on `main`) and whatever signs or verifies the APK on the phone (private repo).
- Integrity of release assets: the APK bytes on GitHub Releases and on the Xposed mirror [README.md; NOTICE.md].
- Integrity of `compat.json`: a false "ok" can push users onto a broken client version; a false "broken" can deny the module [compat.json].
- The `badges` branch and `downloads.json` [download-count.yml]: low value, but it is a write path with a repo-wide token.
- The project's name, logo and official-source list [NOTICE.md]: impersonation is the main abuse this repo can do nothing about by code.
- Owner credentials: the GitHub account that can publish releases; the Actions `GITHUB_TOKEN` scope in this repo.

## findings

Severity is for this channel; the module's own checks may already close some of these and are confirmed only in the private repo.

| # | Severity | Finding | Fix |
|---|---|---|---|
| 1 | Medium | `latest.json` carries a SHA-256 but no signature. A party who can write `main` (or spoof it between the phone and GitHub/jsDelivr) can point users at any APK and give a matching hash. [latest.json] | Sign the pointer: add a detached signature (minisign/Ed25519 or sigstore) over `latest.json` and have the module verify it with a key baked into the build; or verify the APK's signing certificate pin on the phone before offering the install. Confirm in the private repo which of these already exists. |
| 2 | Medium | Badge job token is `contents: write` on the whole repository and force-pushes. A compromised third-party action or a bug in the job could rewrite any unprotected branch. [download-count.yml] | Scope the job: `permissions: contents: write` is needed for the push, so keep the job free of third-party actions (it is: only `gh` and Python), and let the `main` ruleset block its token (no bypass actors; verified: `main: no force-push or delete`). Optionally move the badge to a GitHub App token or to the re-televip.cc Worker so the repo job needs only `contents: read`. |
| 3 | Low | `compat.json` and `latest.json` are served through jsDelivr, which caches `main` for up to 7 days unless purged. A rollback or a pulled release can keep being offered from the CDN. [README.md] | Fetch with a version-pinned path only for the compat list, or purge jsDelivr on each release; make the module prefer GitHub raw and fall back to jsDelivr. |
| 4 | Low | `main` ruleset blocks force-push and delete but does not require a pull request or the repo-checks status, so a single compromised session can commit the update pointer directly. [rulesets, 2026-12-19] | Add "Require a pull request" and the required status check `check / check (AI traces, secrets)` to `main`, no bypass. This repo's only bot pushes to `badges`, so `main` can be fully locked without breaking automation. Owner's call; needs GitHub sudo to save. |
| 5 | Low | Impersonation and re-uploads: the only defence is the NOTICE and the official-source list. [NOTICE.md] | Keep the official-source list in the README and the Telegram channel; publish the APK signing certificate SHA-256 in the README so users and the Xposed mirror can compare; report clones to GitHub via DMCA where needed. |
| 6 | Info | Issues and PRs are open to anyone; any automation that reads them (release notes, triage) must treat their text as data. | Keep automation that reads issue text away from write tokens; the current workflows do not read issues. |

## out-of-scope

What follows reports the repository's own statements and exempts nothing from the audit. The README says the module sends only an update check, the compat list fetch, Premium pass checks (subscribers only) and a daily anonymous users count, never the Telegram account, number, contacts or messages [README.md, "What it sends"]. The NOTICE puts the source out of publication and reserves the name and logo [NOTICE.md]. Modified clients "can put a Telegram account at risk: use at your own risk" [README.md, License].

## production

- `/` : `README*.md`, `CHANGELOG.md`, `COMPATIBILITY.md`, `LICENSE`, `NOTICE.md`, `latest.json`, `compat.json`.
- `/.github/workflows/` : `download-count.yml` (daily badge job, writes `badges`), `repo-checks.yml` (caller of the shared check).
- `/.github/assets/` : images used by the README.
- Branch `badges` : `downloads.json` only, single replaced commit.

## facts

- No source code in this repository; releases hold the built APK [NOTICE.md; repo listing 2026-12-19].
- Update pointer: `latest.json` = version 2.2.0, `TeleVip-2.2.0-release.apk`, SHA-256 present, Telegram channel post reference [latest.json].
- Compat list: `compat.json`, checked 2026-12-17, 18 client packages [compat.json].
- Workflow `download-count.yml`: `permissions: contents: write`; runs on schedule, release events and manual dispatch; pushes with `git push -qf … HEAD:badges` using `GITHUB_TOKEN`; uses no third-party actions [download-count.yml].
- Rulesets on 2026-12-19: `main: no force-push or delete` (2 rules), `badges: no delete` (1 rule), `release tags: no move or delete` (2 tag rules). No require-PR and no required status check on `main` [repository settings, Rulesets page].
- Not read: the private source repository (Premium gate, anti-theft, update verification code), the re-televip.cc Worker, the Xposed Modules Repository mirror's own settings, any secret.

## next

- Confirm in the private repo: does the module verify the APK signer or a signature on `latest.json` before installing an update? If yes, finding 1 drops to Info.
- Owner decision on finding 4 (lock `main` fully).
- Model the Premium / anti-theft logic from source in the Re-TeleVIP-dev thread with the interactive threat-model command, which needs the repository checked out and the owner answering its questions.
