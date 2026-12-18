# Rework of the draft (step 11): what became of each finding

By a sub-agent (Claude Fable 5.2), 2026-12-18, by the brief `briefs/11-rework.md`. Not reviewed by
a person. Changed: `README.md` and one line of `docs/containers.md`; nothing committed. Line
numbers of `devvm` are those of the worktree. "Applied" without a source: both fact checks made the
finding (`handover.md`, "The findings and what became of each"), or the brief decided it.

## `draft-check.md`

- F1: applied. The sentence now says what work devvm serves and names no group of people.
- F2: stands, by the brief reworded as what such work does without a machine of its own ("Without
  such a machine, that work runs ...").
- F3: applied. One sentence above the table names the three ways; every cell of the middle column
  starts with its way.
- F4: applied. The cell is `spares.md` S14's: one `virsh undefine --remove-all-storage`, files
  outside a storage pool by hand; for a container, no `devcontainer` command, `docker rm`.
- F5: no change asked.
- F6: applied. "You" is left only in "A first machine".
- F7: no change asked.
- F8: not for the text in this step (left to the first reader). Three terms were explained or
  replaced in passing: "uid and gid" ("user and group id"), "setuid-root" ("programs that run as
  root (setuid)"), "provisioning" ("the project's set-up script").

## `fact-check-1.md`

- F1: applied as the brief decided: the other axes are not added to the first screen; it now
  points to "Which machine when" ("Other kinds of machine: ...").
- F2: not for the text (it concerns `product-statement.md`). The README names Podman run as root
  and the default system libvirt.
- F3: applied (first screen, the table's last row, "Which machine when", row "Name"): "the clone's
  folder and the branch". Checked against `devvm:728-734`.
- F4: applied: the list of what can change it now ends with a port or socket the user forwards
  (`devvm ssh -R`, `RemoteForward`). First screen and table row: "its connections forward no SSH
  agent" in place of "pass none on" and "none is forwarded". The detail on a `ForwardAgent` line
  that names a socket: checked against `devvm:1883-1886` and applied.
- F5: applied in three places: the table's row points to "Day to day"; "A first machine" says how
  `create` ends on an Ubuntu 24.04 host; "Day to day" says that `create` leaves the VM without
  "clean". Checked against `devvm:4866-4897`.
- F6: applied: "Docker is installed by default, and `create` shows its version before it returns".
  Checked against `devvm:4734-4737`.
- F7: applied: "(1000 where that is below 1000, as for root)". Checked against `devvm:1110-1113`.
- F8: applied: the fourth question is named. Checked against `devvm:514-518`.
- F9: applied (the comment of `devvm reset` and the table's row). Checked against
  `devvm:5052-5056`.
- F10: checked against `devvm:16-19` and `devvm:2259` and applied: "for a user other than root".
- F11: applied: both commands in "Which machine when" carry `devvm -n NAME`. Checked against
  `devvm:1096-1097`.
- F12: checked against `devvm:3588-3590` and applied.
- F13: checked against `devvm:2007-2008` (the folders of `DEVVM_MOUNTS` are planned whatever
  `DEVVM_SHARE_WORKSPACE` says) and applied: "the checkout not shared".
- F14: checked against `devvm:831-835` and applied: "A VM needs KVM and libvirt; a container needs
  neither."
- F15: checked against `devvm:2085-2090` and applied.
- F16: checked against `devvm:1538-1540` and `devvm:5557-5590` and applied, in the words of the
  help; the container images that `prune` also removes are left to `docs/containers.md`.
- F17: applied: "removes a VM with its disk and snapshots, or a container with its volumes".
  Checked against `devvm:4336-4346` and `devvm:5253-5270`.
- F18: applied (the session's F1).
- F19: applied (the session's F2).
- F20: applied (the session's F3). Unlike the wording suggested there, the column also has cells
  from the container made for the project, so that the first screen's "container made for the
  project" has rows.
- F21: not for the text: the seven headings exist; the phrase is in `docs/shared-folders.md`,
  which "### Shared folders" links. The question is the owner's (hand-over, question 14).
- F22: not for the text (the messages are code; hand-over, question 14). One part was applied with
  `fact-check-2.md` F17: the README names `DEVVM_SSH_FORWARD_AGENT=1`.
- Q1, Q2: not for the text.
- Q3: not for the text; `docs/installation.md` left as it is, by the brief.
- Q4: checked against `container/Containerfile:8-10` and `17-25` and applied in `docs/containers.md`: the
  list of packages now says "tini or on Rocky 10 catatonit".
- Suggestions ("True, but perhaps not for this reader"): not applied. The brief keeps every topic
  and the comparison's basis; whether the link to `spares.md`, the passphrase line, the AppArmor
  line and the upgrading line stay is the owner's call.

## `fact-check-2.md`

- F1: applied as the brief decided (see `fact-check-1.md` F1).
- F2: applied (see `fact-check-1.md` F5).
- F3: applied: the default cell says "unless `setup` made agent machines the default", the other
  cell names `create --no-agent`, and both `--from` commands carry `-n NAME`. Checked against
  `devvm:472-475` and `devvm:4444-4448`.
- F4: applied (see `fact-check-1.md` F3). The addition "of one user or of two": checked against
  `devvm:4477-4488` and `defaults.env:42` and not applied, because the fact check itself did not
  try it and asks the owner whether it is meant; the row's left cell says that the system's
  libvirt lists every user's VMs.
- F5: applied: "VM by hand: libvirt's tools do not report it." (`spares.md` S13).
- F6: applied, in the words of `spares.md` S12, which says less than the suggested wording: "On
  the workstation: Docker's documentation offers no way."
- F7: applied (the session's F4).
- F8: applied (see `fact-check-1.md` F17); "the host key of an ordinary machine stays" is in the
  cell. Checked against `devvm:5260-5266`.
- F9: applied (the session's F1).
- F10: applied (the session's F2).
- F11: applied: `setup` stops in three places, the first `create` in one; the stop without a
  public key is a bullet of its own, checked against `devvm:488-498`; the fourth question is named.
- F12: applied (see `fact-check-1.md` F9).
- F13: applied (see `fact-check-1.md` F6); "by default" stands for `DEVVM_PACKAGES`
  (`defaults.env:56`, as the fact check cites it). `--no-wait` is not named: the row says "before
  it returns" of the `create` the README shows.
- F14: checked against `devvm:4220-4229` and applied.
- F15: applied (see `fact-check-1.md` F7). The case of a group id that the image already uses is
  not named (a detail for `docs/shared-folders.md`).
- F16: not applied, by the brief: `docs/installation.md` stays as it is, a question for the owner
  (hand-over, question 18).
- F17: partly applied: the README names `DEVVM_SSH_FORWARD_AGENT=1` and
  `~/.config/devvm/site.env`, checked against `devvm:1868-1869`. The messages that name the README
  are code: not for the text.
- F18: applied (see `fact-check-1.md` F4).
- F19: checked against `devvm:4235-4244` and applied: one sentence on a container's network, with
  the link. The FORWARD policy (`devvm:4160-4166`) stays in `docs/containers.md`.
- F20: checked against `images:11-13` and `docs/containers.md:36-40` and applied.
- F21: applied: the lead names the three ways, each cell names its way, and three rows (`sudo` and
  Docker, the fresh state, removal) have a cell from the `devcontainer` command (`spares.md` S6,
  S12, S14), so the sentence under the table names only what the cells use.
- The table "for which variants they hold": its "no; minor" rows were left, except that
  "`setup-dev` also copies the git name and e-mail" now says "In an ordinary machine".
- Questions about the code: not for the text.
- Suggestions ("True, but of little use"): not applied, as for `fact-check-1.md`.

## Not checked

- Nothing was run on a machine; every output quoted is read from the code.
- "On an Ubuntu 24.04 host": the code tells by QEMU's refusal, not by the host's name
  (`devvm:4866-4872`); the host is named by the code's comment.
- Which init Rocky 9's container image gets: `container/Containerfile:21-25` tries `catatonit`
  first on every system with `dnf` and takes `tini` from EPEL only where that fails; the comment
  above it and `docs/containers.md` say Rocky 9 gets `tini`. Not tried.
- That a VM needs KVM: no check for it was found in `devvm`; the draft said "with KVM", and the
  sentence keeps it for VMs.
- "the machine's home folder" as the place `reset` looks for unpushed work: taken from both fact
  checks, the script behind `unpushed_report` (`devvm:4983`) was not read.
- The cells from the `devcontainer` command rest on `spares.md` alone; its sources were not read
  again.
