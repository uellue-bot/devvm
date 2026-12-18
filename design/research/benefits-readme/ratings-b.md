# Ratings of the arguments in `to-rate.md`

Checked against `readers.md`, `inventory.md`, `spares.md` and the code at the branch
`why-pilot`. Run for the check: `tests/run.sh unit` (all passed, 42 s wall time here).
Not reviewed by a person. Compelling and relevance are given for "ranked" rows only.

| id | true | recognised | duplicate-of | compelling | relevance | note |
|---|---|---|---|---|---|---|
| A1 | doubt | yes | | | | "out of its reach" overclaims: network and shared `.git` stay open |
| A2 | yes | yes | | | | spares E shows recoveries, but no libvirt learning |
| A3 | yes | yes | | | | |
| A4 | yes | yes | | | | |
| A5 | yes | yes | | | | |
| A6 | yes | yes | | | | R8 unclear; fits R2 and R3 |
| A7 | yes | yes | | | | |
| A8 | yes | yes | | | | stubs only, as scope says |
| A9 | yes | yes | | | | |
| A10 | yes | yes | | | | |
| A11 | doubt | yes | | | | packages' place and Podman's subuid lines are not printed |
| E1 | yes | unclear | | | | R2 lacks virtiofs and id mapping vocabulary |
| E2 | yes | yes | | | | |
| E3 | yes | unclear | | | | R2 never chose a cloud image |
| E4 | yes | unclear | | | | uid and file owners not R2's question |
| E5 | yes | yes | | | | |
| E6 | yes | yes | | | | |
| E7 | yes | yes | | | | |
| E8 | yes | yes | | | | |
| E9 | yes | yes | A1 | | | |
| E10 | yes | unclear | | | | R2 usually accepts host keys without thought |
| E11 | yes | yes | A6 | | | |
| E12 | yes | yes | A4 | | | |
| V1 | yes | yes | | | | |
| V2 | yes | yes | | | | |
| V3 | yes | yes | | | | |
| V4 | yes | yes | | | | |
| V5 | yes | yes | | | | bind `DEVVM_MOUNTS` could still add a folder |
| V6 | yes | yes | | | | |
| V7 | yes | yes | | | | quote from an issue not read |
| L2 | yes | yes | | | | |
| L3 | doubt | yes | | | | `--trust-unread-definition` skips the question (devvm 3479, 3590) |
| L4 | yes | yes | | | | |
| L5 | yes | yes | | | | |
| Sa-1 | yes | yes | | 2 | 2 | agent mostly works in shared checkout, which is not listed |
| Sa-2 | yes | yes | | 2 | 2 | |
| Sa-3 | yes | yes | | 3 | 3 | |
| Sa-4 | yes | yes | | 2 | 2 | |
| Sa-5 | yes | yes | | 1 | 2 | |
| Sa-6 | yes | yes | | 1 | 1 | |
| Sa-7 | yes | yes | | 2 | 3 | |
| Sa-8 | yes | yes | | 2 | 3 | |
| Sa-9 | yes | yes | | 2 | 3 | |
| Sa-10 | doubt | yes | | 2 | 1 | network open: can publish elsewhere; R4 usually shares checkout |
| Sa-11 | yes | yes | | 3 | 3 | |
| Sa-12 | yes | yes | | 2 | 2 | |
| Sa-13 | yes | unclear | | 1 | 1 | ACLs on shares are a niche worry |
| Sa-14 | yes | yes | | 2 | 1 | |
| Sa-15 | yes | yes | | 1 | 1 | |
| Sa-16 | yes | yes | | 2 | 1 | |
| Sa-17 | yes | yes | | 2 | 2 | |
| Sa-18 | yes | yes | | 1 | 1 | |
| Sa-19 | yes | yes | | 2 | 1 | |
| Sa-20 | yes | yes | | 1 | 2 | |
| Sa-21 | yes | yes | | 2 | 2 | |
| Sa-22 | yes | yes | | 2 | 2 | |
| Sa-23 | yes | yes | | 2 | 2 | |
| Sa-24 | yes | unclear | | 1 | 1 | FORWARD policy beyond R2b's knowledge |
| Sa-25 | yes | yes | | 1 | 1 | |
| Sa-26 | doubt | yes | | 1 | 1 | containers use the `oci` tag, kept updated, not dated |
| Sa-27 | yes | yes | | 2 | 1 | |
| Sa-28 | yes | unclear | | 1 | 1 | |
| Sa-29 | yes | unclear | | 1 | 1 | |
| Sa-30 | yes | yes | | 1 | 1 | |
| Sa-31 | yes | yes | | 3 | 3 | |
| Sa-32 | yes | unclear | | 2 | 2 | setup-dev options still set the enrolment; fine for the claim |
| Sa-33 | yes | yes | | 1 | 2 | |
| Sa-34 | yes | yes | | 1 | 2 | once per host |
| Sa-35 | yes | yes | | 2 | 1 | |
| Sa-36 | yes | yes | | 1 | 1 | |
| Sa-37 | yes | yes | | 2 | 2 | |
| Sa-38 | yes | yes | | 2 | 3 | |
| Sa-39 | yes | yes | | 2 | 1 | conda users common at a research site |
| Sa-40 | yes | yes | | 2 | 2 | running still needs libvirt group or Podman's subuid lines |
| Sa-41 | yes | yes | | 2 | 2 | |
| Sa-42 | yes | yes | | 2 | 2 | |
| Sa-43 | yes | unclear | | 1 | 1 | |
| Sa-44 | doubt | yes | | 2 | 3 | 42 s wall time here, not about 20 s |
| Sa-45 | yes | yes | | 1 | 2 | |
| Sb-1 | yes | yes | Sa-40 | 2 | 2 | |
| Sb-2 | yes | yes | Sa-34 | 2 | 2 | |
| Sb-3 | yes | yes | Sa-31 | 3 | 3 | |
| Sb-4 | yes | unclear | Sa-32 | 2 | 2 | |
| Sb-5 | yes | yes | | 1 | 2 | |
| Sb-6 | yes | yes | Sa-37 | 2 | 2 | |
| Sb-7 | yes | yes | Sa-38 | 2 | 3 | |
| Sb-8 | yes | yes | Sa-39 | 2 | 1 | |
| Sb-9 | yes | yes | | 2 | 2 | default 16 GB memory equals the laptop's |
| Sb-10 | yes | yes | Sa-35 | 2 | 1 | |
| Sb-11 | yes | yes | Sa-36 | 1 | 1 | |
| Sb-12 | yes | yes | | 2 | 2 | |
| Sb-13 | yes | yes | | 1 | 3 | |
| Sb-14 | yes | yes | | 1 | 2 | agent commits under one's own name, wanted or not |
| Sb-15 | doubt | yes | | 2 | 2 | dated build holds for libvirt; containers use updated tags |
| Sb-16 | yes | yes | Sa-27 | 2 | 1 | |
| Sb-17 | yes | yes | | 1 | 1 | |
| Sb-18 | yes | yes | | 2 | 3 | agent machines hold all work in the home folder |
| Sb-19 | yes | yes | Sa-30 | 1 | 1 | |
| Sb-20 | yes | yes | Sa-11 | 3 | 3 | |
| Sb-21 | yes | yes | Sa-13 | 2 | 2 | build output reason more familiar than ACLs |
| Sb-22 | yes | yes | Sa-14 | 2 | 1 | |
| Sb-23 | yes | yes | | 2 | 2 | |
| Sb-24 | yes | yes | Sa-19 | 2 | 1 | |
| Sb-25 | yes | yes | Sa-18 | 1 | 1 | |
| Sb-26 | yes | yes | Sa-8 | 2 | 3 | |
| Sb-27 | yes | yes | Sa-9 | 2 | 3 | |
| Sb-28 | yes | yes | | 2 | 2 | by default; nothing stops a user adding one |
| Sb-29 | yes | yes | Sa-3 | 3 | 3 | |
| Sb-30 | yes | yes | | 2 | 2 | |
| Sb-31 | yes | yes | Sa-7 | 2 | 3 | |
| Sb-32 | yes | yes | Sa-2 | 2 | 2 | |
| Sb-33 | yes | yes | Sa-42 | 2 | 2 | |
| Sb-34 | yes | yes | Sa-41 | 2 | 2 | |
| Sb-35 | yes | yes | Sa-21 | 2 | 2 | |
| Sb-36 | yes | yes | Sa-22 | 2 | 2 | |
| Sb-37 | yes | yes | Sa-20 | 1 | 2 | |
| Sb-38 | yes | unclear | Sa-43 | 1 | 1 | |
| Sb-39 | yes | yes | | 2 | 2 | |
| Sb-40 | yes | yes | Sa-23 | 2 | 2 | |
| Sb-41 | yes | yes | Sa-44 | 2 | 3 | |
| Sb-42 | yes | yes | | 2 | 2 | |
| Sb-43 | yes | yes | Sa-25 | 1 | 1 | |
