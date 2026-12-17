# Ratings, second round (step 7)

Not reviewed by a person. Claims checked against `inventory.md` and, where named, the code of the worktree (`devvm`, `images`, `tests/e2e/containers.sh`).

| id | compelling | relevance | true | duplicate-of | note |
|---|---|---|---|---|---|
| R01 | 2 | 2 | yes | | Same commands on all backends, backed by e2e on both tools |
| R02 | 2 | 2 | yes | | Concrete setuid risk, fail-closed; matches `ids_unmapped_reason`, keep-id |
| R03 | 1 | 2 | yes | | Useful guard, but small; one line in site.env |
| R04 | 2 | 1 | yes | | Every short name has an `oci` key; target-like guest |
| R05 | 1 | 1 | yes | | Defensive detail; rarely felt until a daemon is down |
| R06 | 2 | 3 | yes | | Core daily benefit, plainly stated; no agent machines |
| R07 | 1 | 2 | yes | | Handy overview, not a reason to adopt devvm |
| R08 | 3 | 3 | yes | | Directly answers the person's fear; strong, concrete mechanism |
| R09 | 2 | 1 | yes | | Real benefit, but GPU is a side feature per owner |
| R10 | 2 | 2 | yes | | First-run friction removed; quotes the actual setup message |
| R11 | 2 | 2 | yes | | Containers as agent machines; e2e covers Podman only |
| R12 | 1 | 2 | yes | | Shows it keeps working; "libvirt: not asked" is real output |
| R13 | 1 | 1 | yes | | Good refusals, but a consolation, not a reason |
| R14 | 2 | 2 | doubt | | Docker: host reaches every container port, not only SSH |
| R15 | 3 | 3 | yes | | Seconds-long reset to known state is decisive for test runs |
| R16 | 1 | 2 | yes | | One table, unique names; overview rather than a draw |
| R17 | 1 | 1 | yes | | Prerequisite check with one command; GPU "also works" only |
| R18 | 3 | 3 | doubt | | Site opt-in `DEVVM_SSH_FORWARD_AGENT=1` allows `ssh -A` |
| R19 | 1 | 2 | yes | R10 | Same setup-without-libvirt argument, vaguer |
