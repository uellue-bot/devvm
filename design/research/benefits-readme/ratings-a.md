# Ratings of the arguments in `to-rate.md`

By a rating agent, 2026-12-18, at `f9c3479`; not reviewed by a person. Checked against
`inventory.md` and the code (`devvm`, `defaults.env`, `images`, `install.sh`,
`guest/setup-dev.sh`, `.devvm/provision.sh`, `.githooks/pre-push`). Run:
`tests/run.sh unit` (all passed, 42.7 s here; 661 `test_*` functions counted with
`git grep`). Read: `modama-rdm/devvm#16` with `werkstatt-read` (the quote of V7 is a
`[data]` line there, a user's words). No machine was made.

Columns: true (yes, doubt), recognised (yes, unclear, no), duplicate-of (an earlier id,
same reader), compelling and relevance 0 to 3 for ranked rows only ("-" for fixed rows),
note.

| id | true | recognised | duplicate-of | compelling | relevance | note |
|---|---|---|---|---|---|---|
| A1 | doubt | yes | - | - | - | Shared `.git` and files the host runs are in reach; network open |
| A2 | yes | yes | - | - | - | After packages, group and `setup`; Ubuntu 24.04 host: no "clean" |
| A3 | yes | yes | - | - | - | Shared checkout only; a remote machine clones |
| A4 | yes | yes | - | - | - | Claude login stays unless a token file is set |
| A5 | yes | yes | - | - | - | Snapshot, reset, save refused for containers |
| A6 | yes | yes | - | - | - | R3 above all; R2 has one machine |
| A7 | yes | yes | - | - | - | Reset, snapshot, save, test with reset refused on containers |
| A8 | yes | yes | - | - | - | Needs NVIDIA Container Toolkit; no test on a real GPU |
| A9 | yes | yes | - | - | - | Docker needs its group; rootless Podman needs subuid entries |
| A10 | yes | yes | - | - | - | - |
| A11 | yes | yes | - | - | - | Prerequisites need sudo once; "short" is a judgment |
| E1 | yes | unclear | - | - | - | R2 has not met virtiofs or id mapping |
| E2 | yes | yes | - | - | - | Shared checkout is not reset |
| E3 | yes | unclear | - | - | - | R2 never chose a cloud image |
| E4 | yes | unclear | - | - | - | R2 feels it only as wrong file owners |
| E5 | yes | yes | - | - | - | - |
| E6 | yes | yes | - | - | - | - |
| E7 | yes | yes | - | - | - | Host key of an ordinary machine is kept |
| E8 | yes | unclear | - | - | - | The group line needs sudo, which R2 may lack |
| E9 | yes | yes | A1 | - | - | `ssh -A` possible where the site allows it |
| E10 | yes | unclear | - | - | - | R2 usually just accepts the key |
| E11 | yes | yes | A6 | - | - | - |
| E12 | yes | yes | A4 | - | - | - |
| V1 | yes | yes | - | - | - | - |
| V2 | yes | yes | - | - | - | - |
| V3 | yes | yes | - | - | - | The person's public key and a token given by option go in |
| V4 | yes | yes | - | - | - | - |
| V5 | yes | yes | - | - | - | Unless `DEVVM_MOUNTS` shares a folder |
| V6 | yes | yes | - | - | - | - |
| V7 | yes | yes | - | - | - | Quote found in `modama-rdm/devvm#16`, a user's line |
| L2 | yes | yes | - | - | - | - |
| L3 | doubt | yes | - | - | - | `--trust-unread-definition` trusts without the question or a terminal |
| L4 | yes | yes | - | - | - | No size bound on a copy out |
| L5 | yes | yes | - | - | - | Scope as stated; elsewhere only a warning |
| Sa-1 | yes | unclear | - | 2 | 1 | R4 shares the checkout; list covers repositories in the machine's home |
| Sa-2 | yes | yes | - | 2 | 1 | Question comes only when unpushed work is found |
| Sa-3 | doubt | yes | - | 3 | 3 | Shared checkout is not reset: its build leftovers stay |
| Sa-4 | yes | yes | - | 2 | 3 | - |
| Sa-5 | yes | yes | - | 1 | 2 | - |
| Sa-6 | yes | unclear | - | 1 | 1 | R7's agents run tests inside the machine |
| Sa-7 | yes | yes | - | 2 | 3 | - |
| Sa-8 | yes | yes | - | 2 | 3 | - |
| Sa-9 | yes | yes | - | 2 | 2 | - |
| Sa-10 | doubt | unclear | - | 2 | 1 | No upstream credentials, but network is open; R4 shares the checkout |
| Sa-11 | yes | yes | - | 2 | 3 | - |
| Sa-12 | yes | yes | - | 2 | 2 | - |
| Sa-13 | doubt | unclear | - | 1 | 1 | Container volume is the tool's; ACL claim shown for VMs only |
| Sa-14 | yes | yes | - | 2 | 2 | - |
| Sa-15 | yes | yes | - | 1 | 2 | - |
| Sa-16 | yes | yes | - | 2 | 1 | Ubuntu 26.04 hosts only |
| Sa-17 | yes | unclear | - | 1 | 2 | R2 may not know `ssh -L`; fits R2c better |
| Sa-18 | yes | yes | - | 1 | 2 | - |
| Sa-19 | yes | yes | - | 2 | 1 | - |
| Sa-20 | yes | yes | - | 1 | 2 | - |
| Sa-21 | yes | yes | - | 2 | 2 | - |
| Sa-22 | yes | yes | - | 2 | 2 | - |
| Sa-23 | yes | yes | - | 2 | 2 | - |
| Sa-24 | yes | unclear | - | 1 | 2 | Without root only a note to check the FORWARD policy |
| Sa-25 | yes | yes | - | 2 | 1 | Only where Docker is installed too |
| Sa-26 | doubt | yes | - | 2 | 2 | Dated build with sha256 for VMs; containers use an updated tag |
| Sa-27 | yes | yes | - | 2 | 1 | - |
| Sa-28 | yes | unclear | - | 1 | 1 | Expected, not noticed |
| Sa-29 | yes | unclear | - | 1 | 1 | Reader never sees the problem avoided |
| Sa-30 | yes | yes | - | 1 | 2 | A limitation, said well |
| Sa-31 | doubt | yes | - | 3 | 3 | site.env is each user's own file; binds projects, not colleagues |
| Sa-32 | yes | unclear | - | 1 | 1 | Protects the user from a project, more than the host |
| Sa-33 | yes | yes | - | 1 | 2 | - |
| Sa-34 | yes | yes | - | 2 | 2 | Pool folder is made before the file is written |
| Sa-35 | doubt | yes | - | 1 | 1 | Disk-against-image check runs after the download (4540-4541) |
| Sa-36 | doubt | yes | - | 2 | 2 | Once the VM is defined, `create` says it exists: destroy first |
| Sa-37 | yes | yes | - | 2 | 2 | - |
| Sa-38 | yes | unclear | - | 1 | 2 | Joining the group needs root once |
| Sa-39 | yes | unclear | - | 1 | 1 | Only conda users who hit it recognise it |
| Sa-40 | yes | yes | - | 2 | 3 | - |
| Sa-41 | yes | yes | - | 2 | 2 | - |
| Sa-42 | yes | yes | - | 2 | 2 | - |
| Sa-43 | yes | unclear | - | 1 | 1 | - |
| Sa-44 | doubt | yes | - | 2 | 3 | 661 confirmed; took 42.7 s here, not about 20 s |
| Sa-45 | yes | yes | - | 2 | 2 | - |
| Sb-1 | yes | yes | Sa-40 | 2 | 3 | - |
| Sb-2 | yes | yes | Sa-34 | 2 | 2 | Agent account offers "none" on a first run |
| Sb-3 | yes | yes | Sa-31 | 3 | 3 | Limits sit in each user's own site.env, no host-wide file |
| Sb-4 | yes | unclear | Sa-32 | 1 | 1 | Protects the user from a project, more than the host |
| Sb-5 | yes | yes | - | 1 | 2 | Same argument as Sa-33, other reader |
| Sb-6 | yes | yes | Sa-37 | 2 | 2 | - |
| Sb-7 | yes | unclear | Sa-38 | 1 | 2 | The printed line needs sudo |
| Sb-8 | yes | unclear | Sa-39 | 1 | 1 | - |
| Sb-9 | yes | yes | - | 2 | 2 | Default memory equals the laptop's 16 GB |
| Sb-10 | yes | yes | Sa-35 | 1 | 2 | All four checks precede `image_download` |
| Sb-11 | doubt | yes | Sa-36 | 2 | 2 | Ctrl-C while waiting for cloud-init leaves the VM: destroy needed |
| Sb-12 | yes | yes | - | 2 | 2 | - |
| Sb-13 | yes | yes | - | 1 | 3 | - |
| Sb-14 | yes | yes | - | 1 | 2 | - |
| Sb-15 | doubt | yes | - | 2 | 2 | "Dated build" holds for VMs, not for container images |
| Sb-16 | yes | yes | Sa-27 | 2 | 1 | - |
| Sb-17 | yes | unclear | - | 1 | 1 | Same argument as Sa-28, other reader |
| Sb-18 | yes | yes | - | 2 | 2 | Same argument as Sa-1; fits R7 better |
| Sb-19 | yes | yes | Sa-30 | 1 | 2 | - |
| Sb-20 | yes | yes | Sa-11 | 2 | 3 | - |
| Sb-21 | yes | yes | - | 2 | 2 | In a container it is the tool's volume |
| Sb-22 | yes | yes | Sa-14 | 2 | 2 | - |
| Sb-23 | doubt | yes | - | 2 | 3 | Not every option: `-A`, `-X`, `-Y` are refused |
| Sb-24 | yes | yes | Sa-19 | 2 | 1 | - |
| Sb-25 | yes | yes | Sa-18 | 1 | 2 | - |
| Sb-26 | yes | yes | Sa-8 | 2 | 3 | - |
| Sb-27 | yes | yes | Sa-9 | 2 | 2 | - |
| Sb-28 | yes | yes | - | 2 | 2 | Same argument as Sa-10, without its overclaim |
| Sb-29 | yes | yes | Sa-3 | 3 | 3 | - |
| Sb-30 | yes | yes | - | 2 | 2 | Same argument as Sa-4, other reader |
| Sb-31 | yes | yes | Sa-7 | 2 | 3 | - |
| Sb-32 | yes | yes | Sa-2 | 2 | 1 | - |
| Sb-33 | yes | yes | Sa-42 | 2 | 2 | - |
| Sb-34 | yes | yes | Sa-41 | 2 | 2 | - |
| Sb-35 | yes | yes | Sa-21 | 2 | 2 | - |
| Sb-36 | yes | yes | Sa-22 | 2 | 2 | - |
| Sb-37 | yes | yes | Sa-20 | 1 | 2 | - |
| Sb-38 | yes | unclear | Sa-43 | 1 | 1 | - |
| Sb-39 | yes | yes | - | 2 | 2 | Without root only a note to check the FORWARD policy |
| Sb-40 | yes | yes | Sa-23 | 2 | 2 | - |
| Sb-41 | yes | yes | Sa-44 | 2 | 3 | 42.7 s reproduced here |
| Sb-42 | yes | yes | - | 2 | 2 | - |
| Sb-43 | yes | yes | Sa-25 | 2 | 1 | - |

Rows rated: 122 (34 fixed, 88 ranked).
