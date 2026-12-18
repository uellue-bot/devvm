# Notes of the drafter (step 10)

Written with the draft of `README.md`, 2026-12-18. Not reviewed by a person. "Old text" is
`git show upstream/main:README.md`; its sections now lie under `docs/`.

## Facts of the old first screen that the new README leaves out or changes

| Old text | In the new README | Why |
|---|---|---|
| "libvirt/KVM virtual machines for development and tests" | a VM by default, or a Podman or Docker container; "KVM" is not said | product statement P1; KVM is a term the reader need not know |
| "quick to create, reset and destroy" | left out | "quick" has no measurement behind it |
| "as long-lived as you like" | kept, in "The commands" ("A machine lives as long as wished") | |
| "one per git branch or worktree" | first screen: named after the project and the branch; "worktree" only in the body | a linked worktree is no term of the first screen |
| "Like a devcontainer, but a whole machine" | left out | the reader may not know a devcontainer; product statement, "Where it differs" |
| The purpose list: Docker Compose orchestration, privileged containers, kernel and system settings, system-wide installs | reduced to the table in "Which machine when" (its own kernel, `sudo`, Docker and Docker Compose inside) | the case of reader R2; "privileged containers", "kernel and system settings" and "system-wide installs" are not said in these words |
| "membership in the host's `docker` group is effectively root" | kept, in "Machines in containers" | |
| "where its mistakes do not hit the host system" | not said as a whole claim; "What the machine can reach" says what is out of reach and what is not | a shared checkout is writable (E3) |
| "No host credentials are passed to the VM, except a Claude Code token if you opt in" | kept, and the git name and email named as what an ordinary machine gets | inventory C18 |
| "`devvm` acts on the git repository of the current directory, the *project*" | said as "the current checkout's machine"; the word "project" is used but not defined | length |
| Prerequisites: `curl`, `python3`, the Rocky 10 and Docker forward rule, SELinux, running under `sudo` | left to `docs/prerequisites.md` | reference |

## Facts of the old "Usage" that the new README leaves out

- `-y` for `reset` and `destroy` in scripts: left to `docs/usage.md` and the help.
- `create --no-wait`, and `devvm wait` with `devvm snapshot` completing it: `wait` is only
  named in the command list.
- An SSH key with a passphrase (`wait` asks once, `ssh-add` avoids later prompts): left out
  for length. It concerns the first reader, who may well have such a key: a candidate to
  put back into "A first machine".
- The VM sits on libvirt's NAT network; ports at the VM's address (`devvm ip`) or by
  `devvm ssh -L`: left out; `ip` is only named in the command list.
- `snapshot NAME`, `-u`, `-l`, `-d` and that `ls` shows the snapshot names: only "named
  states" in the command list.
- `save`: that it frees RAM and CPUs and survives a host reboot, where the saved state
  lies, that `reset` discards it; `start` continuing a paused VM; "the words are libvirt's":
  left out, except the line in the command list.
- `status -v`: left out.
- "`devvm --help` outside a git repository fails": false since b2b96c8 (inventory TC1); the
  new text says only that `devvm` and `devvm --help` print the commands.
- Commands that take no arguments refuse them; a command on a machine that does not exist
  says so: left out.
- `reset` sets the VM's clock; a reset to a snapshot taken while off boots the VM; `reset`
  reverts volumes too: left out. Kept: it does not revert shared folders.
- "about 100 GB per VM" for the pool (setup's own words; inventory Z13, not verified): left
  out for length.

## Where I was unsure of a fact

- **The pool folder** "which a user usually cannot create": from `spares.md` (one machine's
  `stat` of `/var/lib/libvirt/images`) and the code's stop message, not from several hosts.
- **Hosts.** "Its tests with real machines run in CI on an Ubuntu 26.04 host": from the
  workflow file (`e2e` job, `runs-on: ubuntu-26.04`) and inventory TC9. Whether CI passed
  was not checked. The old text's "are supported" for six host releases is not repeated.
- **The example output of `create`**: the lines are those of `next_steps` in `devvm`,
  shortened (the lines `snapshot dev` and "Test runs" are left out); the name
  `myproject-main` is composed by the naming rule, not taken from a run. Marked in the text
  as "from the code's messages, shortened".
- **"plan a snapshot, whose revert can fail"** (by hand): `spares.md` A11 takes this from a
  comment in devvm's code, not from a page of the other tools.
- **"remove whichever is named without a question"** (by hand): `spares.md` A12 and B5, from
  manual pages; not tried. Whether every general tool removes a running machine without a
  further option was not checked.
- **"files can show another owner inside than outside"**: `spares.md` A9 has it only where
  the host user's id differs from the machine user's; hence "can".
- **"Docker and Docker Compose" inside a VM**: from `DEVVM_PACKAGES` and its comment in
  `defaults.env` (Debian and Ubuntu name Compose; for Rocky it says "Docker CE from Docker's
  repository" and does not name Compose). Holds for the default guest.
- **"`sudo`" in a container**: from inventory C16 ("containers get sudo but no Docker"); the
  Containerfile was not opened by me.
- **`DEVVM_SHARE_WORKSPACE=0 devvm create`** as the way to an unshared machine: from the
  first comment of `defaults.env` (one-off overrides in the environment) and
  `require_unshared`, which reads the machine and not the setting. Not run.
- **"libvirt's system connection"** stands for `qemu:///system`; the scope of "served as
  you" is that of inventory M6 and M10.
- **The first screen's third bullet** ("no connection hands the machine the workstation's
  ssh keys") is the reader's wording of "no ssh agent, X11 or local command is forwarded";
  the exact wording and `DEVVM_SSH_FORWARD_AGENT` are in "What the machine can reach".
- **"a pinned Debian 13"** on the first screen holds for the default, a VM; for a container
  the image is the distribution's tag (said under "The guest's image").
- **"Most commits in the history carry the co-author line of a coding agent"**: 111 of the
  121 commits of `upstream/main` (`git log` with the `Co-Authored-By` trailer; `why.md` has
  the same figure). The outline's "reviewed by its owner" is not in the text: the history
  does not show it.
- **Why devvm exists** (end of "What it takes off you"): two sentences in the sense of W7,
  W13, W17 and W18; no quote. W33 is carried by the first screen's "It is for people who
  ...", without the word "colleague".

## Things the next steps should know

- **Length.** `wc -w` gives 2 472 words; without the fenced code blocks 2 229. The brief's
  aim was 1 500 to 2 200. The sections whose headings the code cites, the command list and
  the links make up the excess; I did not cut them further.
- **The first screen** is 258 words without its code block (283 with it, by `wc -w`).
- **"You" outside steps**: the heading "What it takes off you" (the outline's) and the bold
  line "Shared folders are served as you", which `defaults.env` cites by name.
- **Cited section names**: "Prerequisites" is now a third-level heading under "A first
  machine"; "The guest's image" a third-level heading under "Which machine when"; "Shared
  folders are served as you" a bold line under "Shared folders", as in the old text. Help
  and messages that say "README" for the `cp` link rule, `ssh -A` and `DEVVM_TEST_COMMAND`
  now find one line each here and the detail in `docs/`.
- **Names.** The project name that the brief excludes appears only inside the repository's
  URLs, which the brief gives. `LICENSE` names its copyright holder; the README only links
  the file.
- **Not said**: A5 as a means for an administrator (corrected: a user's own cap); Z1 only
  as "not built" in the table's GPU row; nothing of area Z otherwise.
- **Read beyond the list**: the first 30 lines of `frame.md`, because the brief says "what
  the frame lists" without naming the file; nothing else outside the brief's list.
- Not run: `tests/run.sh`. Run: `./devvm --help`, `./devvm --version`, `./devvm images`,
  and `python3 -I tools/check_private_data.py --files README.md` (exit status 0).
