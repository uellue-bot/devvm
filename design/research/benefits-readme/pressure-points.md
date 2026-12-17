# Pressure points (step 6)

Written by the session from `ranking.md` (computed by `rank.py` from the two blind ratings); not reviewed by a person. Raters: `ratings-a.md` Opus, `ratings-b.md` Fable (`key-raters.md`); writers in `key-writers.md`.

## The result under the skill's rules

307 statements; 7 not built, 12 doubted by a rater, 110 left out as duplicates, 45 disputed; 151 candidates. Scores are compelling × relevance, so each rater's score is one of 0, 1, 2, 3, 4, 6, 9. Three candidates have 9 from both raters; the next 14 are tied at 6. The skill's cut ("the top 10 to 12; a tie at the cut stays whole up to 15, else goes to the body") puts the tied group of 14 in the body, since 3 + 14 = 17 > 15. **The pressure points are therefore three:**

| id | reader | desire | scope | in short |
|---|---|---|---|---|
| S054 | developer with a coding agent | safety | all | No SSH agent, X11 or local command is forwarded on any devvm connection, whatever `~/.ssh/config` says: an agent with `sudo` in the machine cannot use the person's keys. |
| S125 | developer | control | all (not for a detached HEAD) | One machine per branch or worktree: what is installed or broken for one branch does not reach the other or the host. |
| S197 | person directing agents | safety | agent machines (libvirt and containers) | An agent machine shares nothing and gets no forwarded agent, git identity or Claude token: an unattended agent has nothing to act as the person with. |

**The tie at 6 (body under the rules; the first candidates if the person widens the cut):** S007 shared checkout, edit on the host and run in the machine (libvirt, containers; not agent machines); S014 unit tests in about 20 s (contributors); S032 same file owner on both sides (libvirt, rootless Podman); S048 unshared machine, the agent's work reaches the host only as fetched commits (all backends); S049 reset in seconds between test runs (libvirt); S057 `devvm ssh` without looking up address or key (all); S116 no machine name to invent (all); S144 works with only Podman or Docker (hosts without libvirt); S150 `reset` makes experiments cheap (libvirt); S159 every test run starts from "clean" (libvirt); S167 one `create` does everything (all; snapshot only libvirt); S183 ready guest, `docker compose up` works at once (libvirt guests); S263 the agent's `sudo` and Docker are the machine's, not the host's (libvirt guests); S277 the agent and its tools live in the machine (ordinary machines).

**Disputed (body), the strongest:** S170 and S300 `devvm test` before a merge (test runner; 4 against 9); S227 and S296 `--image` for an Ubuntu or Rocky target (4 against 9); S038 project provisioning written once; S273 `setup-dev` in one command; S047 the trust question for a remote's `.devvm/`; S214 one `create` for a first visitor (each 6 against 4).

**Doubted, left out, worth knowing for a draft:** S090 (rated 9 and 9: "a machine of its own for Docker Compose") was doubted by both, because Docker inside holds only for VMs while its scope said "all"; S178 "the host was never touched" does not hold with a shared checkout; S064 the `libvirt` group is close to root.

## The person's decision

`[stand-in]`, step 6, answer 10: "Take the wider cut of 17. Three points are too few to shape a whole README." The pressure points for a draft are therefore the three above and the 14 tied at 6, grouped by desire in the text; S054 and S197 count as one safety argument. Before a draft, S054's scope needs a fix: `devvm ssh -A` forwards the agent into an ordinary machine where `site.env` sets `DEVVM_SSH_FORWARD_AGENT=1` (inventory 8), so "on any devvm connection" holds for agent machines and for sites without that opt-in.

## Coverage against the areas' weights

| Area (inventory) | Weight: introducing change, last change | Pressure point | Below the cut |
|---|---|---|---|
| 17 Machines in containers | 05370d4, 2026-12-15, +3398 lines, the largest | none | S144 |
| 15 Agent machines | 433fce8, 2026-12-08, +2939 | S197 | — |
| 14 A machine from a remote | ea69005, 2026-12-08, +1566 | S197 (`--from`) | S047 disputed |
| 12 cp | 4b2b2e2, 2026-12-08, +1514 | none | none |
| 11 Test runs | 5baa2a1, +740 | none | S159; S170, S300 disputed |
| 8 SSH | d28c2d8, +560 | S054 | S057 |
| 10 Snapshots and reset | a69c447, +576 | none | S049, S150 |
| 5 Guest images | fef2820, 2026-12-12, +624 | none | S227, S296 disputed |
| 3 Machine names | 1b229a0, 583c118 | S125 | S116 |
| 6 Shared folders | c3df199 | none | S007, S032 |

| Variant | Pressure point that holds for it |
|---|---|
| libvirt (default) | S054, S125, S197 |
| Podman, Docker | S054, S125, S197 (none specific to containers) |
| shared checkout (default) | S054, S125 |
| unshared | S054, S125 (none specific; S048 below the cut) |
| from a remote | S197 |
| agent machine | S197 |
| guests other than Debian | none specific (S227 disputed) |

Large or recent areas without a pressure point: containers (the largest and most recent), cp, test runs, snapshots and reset, guest images. Variants none specifically holds for: containers, unshared, guests other than Debian. Under step 6, each gets the second round; step 7 allows one round. Proposed: containers (largest and most recent; the stand-in asked to treat GPU as "also works").
