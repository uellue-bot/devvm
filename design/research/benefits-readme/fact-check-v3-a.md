# Fact check of the README draft (step 11)

Not reviewed by a person. Subject: `README.md` in the working tree of branch `why-d` (the
same text as commit b3d7ad1), checked against `devvm`, `defaults.env`, `images`,
`install.sh`, `cloud-init/`, `guest/`, `tests/run.sh`, `.github/workflows/tests.yml` and
the headings of `docs/*.md`. `./devvm --help`, `./devvm images`, `./devvm version` and
`./devvm --version` were run, as was `devvm --help` from `/`. The text it replaces is
`git show f980c78:README.md`. Line numbers `README:n` refer to the draft.

## Findings

- **F1** README:6-7, first screen: "work freely in there, with what could do real damage
  kept out of reach". By default the checkout is shared writable. From the machine, an agent
  can change git hooks, git settings, `.devvm/config.env` and `.devvm/commands.sh`, which
  then run on the workstation. So part of what can do real damage is still in reach. The
  owner's words (W13) are relative: "out of reach that could cause more damage than what
  one is willing to absorbe". Sources: `defaults.env:63-67`, `devvm:1993-2003`,
  `docs/shared-folders.md:78-91`, `spares.md` P3. Corrected: "with what could do more
  damage than one is willing to absorb kept out of reach".
- **F2** README:10-11: "It is for people who let a coding agent work on their code on their
  own Linux workstation, or hold back from it." No line of `why.md` names people who hold
  back. W33 `[answered]` names someone who "works with agents" and "got uncomfortable".
  W6 names people who keep running agents on the workstation. Corrected: "It is for people
  who let a coding agent work on their code on their own Linux workstation and have become
  uneasy about it."
- **F3** README:19-20: "By default that folder, the git name and email, and nothing else of
  the home folder". This is wrong in two ways:
  - For a linked worktree, `create` also shares the main repository's git directory at its
    host path (`devvm:1996-2003`). That directory is usually in the home folder.
  - The git name and email reach the machine only through `setup-dev` (`devvm:6511-6512`),
    not through `create`.

  Corrected: "By default that folder (for a linked worktree also the main repository's
  git directory), the git name and email once `devvm setup-dev` copies them, and nothing
  else of the home folder".
- **F4** README:92-94: "devvm switches all three off on every connection it makes and
  refuses a connection for which the user's own ssh configuration would switch one on."
  devvm's own `-o ForwardAgent=no -o ForwardX11=no -o PermitLocalCommand=no` come first
  and beat a "yes" in the user's file (`devvm:1420`; comment at `devvm:1828-1836`). So such a
  line is overridden, not refused. devvm refuses a connection in two cases:
  `-A`, `-X` or `-Y` on the command line, or a `ForwardAgent` line that names a socket
  path or a variable (`devvm:1856-1885`). Corrected: "devvm switches all three off on every
  connection it makes, also against the user's own ssh configuration, and refuses a
  connection where `-X` or `-Y` is typed, or where that configuration names an agent
  socket for it."
- **F5** README:100, heading: "Root in a virtual machine is not root on the workstation's
  files." The heading states this without a condition. It holds only where devvm serves
  the folders itself. That needs a virtiofsd with `--translate-uid` and the migration
  options (1.13 or later), libvirt's system connection, and devvm not run as root
  (`devvm:2245-2266`). Ubuntu 22.04 and 24.04 are among the hosts the README lists, and
  their virtiofsd is older. There libvirt serves the folders as root, and `create` and
  `start` only warn (`devvm:2205-2227`, `docs/shared-folders.md:68-72`). The body says
  so, but the heading does not. Corrected heading: "Root in a virtual machine is not root
  on the workstation's files, where the host's virtiofsd allows it."
- **F6** README:280-283: "A shared checkout is writable from the machine ... git hooks and
  git settings, which then run on the workstation at the next git command in that
  checkout. The unshared way ... avoids this." The list leaves out
  `.devvm/config.env` and `.devvm/commands.sh`, which devvm loads on the workstation at
  every call. It also leaves out what the project runs from its own tree on the host.
  Both the old text and `docs/shared-folders.md:78-87` say this. The draft notes do not
  record dropping it. Corrected: "... and also git hooks and git settings, which run at
  the next git command there, and `.devvm/config.env` and `.devvm/commands.sh`, which
  devvm loads at its next command there."
- **F7** README:196-201, "First steps", step 1: "Until everything is in place it stops ...
  The packages for virtual machines are missing: it prints one `sudo` line ...". This
  holds only on a host with neither Podman nor Docker. With either one installed, setup
  does not stop for libvirt's packages. It says they are "needed only for VMs, not for
  machines in containers", proposes the folder `~/.local/state/devvm`, and ends with
  `Next: in a git checkout of your project, run: devvm create --backend podman` (or
  `docker`) (`devvm:459-464, 571-590`). With the usual Docker, that `create` then refuses
  the shared checkout (`devvm:4196-4201`). Corrected: add "Where Podman or Docker is
  installed and libvirt is not, setup does not stop for these packages but sets up
  machines in containers, and names `devvm create --backend podman` (or `docker`); for a
  virtual machine, install the packages first."
- **F8** README:224-225: "the login is kept in the machine". README:68 and :151 say
  `devvm reset` goes back to "clean". The snapshot "clean" is taken by `create`, before
  `setup-dev`. So a reset to it removes Claude Code, its login and the git identity.
  devvm's own messages offer `snapshot dev` for exactly this: `next_steps` says "a
  baseline that keeps Claude Code" (`devvm:3197`), and so does `setup_dev_next`
  (`devvm:6540-6551`). The README does not say this anywhere. Corrected, step 4: "...; the
  login is kept in the machine, but a `devvm reset` to "clean" goes back to before
  `setup-dev`. To keep both, run `devvm snapshot dev` after `setup-dev` and use
  `devvm reset dev` later."
- **F9** README:290: "devvm runs on Linux with an x86-64 processor only." Nothing in devvm
  checks the processor (no `uname`). The limit comes from what devvm uses:
  - the guest images are x86_64 and amd64 builds (`images:18-23`);
  - the install line names `qemu-system-x86` (`devvm:67-73`);
  - `setup-dev` installs Node.js `linux-x64` (`guest/setup-dev.sh:125-129`).

  Corrected: "devvm is made for Linux on x86-64: its guest images and what `setup-dev`
  installs are x86-64 builds."
- **F10** README:255-257: "devvm shows the remote's `.devvm/` folder ... and asks whether
  it is trusted." devvm lists the folder's files with their sizes and names the command
  that prints them. When the folder changed since the last answer, it shows the
  difference (`devvm:3604-3623`). Corrected: "devvm lists the files of the remote's
  `.devvm/` folder, which runs on the workstation, with the command that prints them (or,
  when it changed, the difference), and asks whether it is trusted."
- **F11** README:151: "reset ... lists unpushed work first and asks". It asks only when it
  lists something (`devvm:5051-5055`). Corrected: "lists unpushed work first and, if there
  is any, asks". The old text said it this way.
- **F12** README:96-98: "An ordinary machine shares the checkout ..., the folders the
  settings name, and the git name and email." The git name and email are copied by
  `setup-dev` (part `git`), not shared (`devvm:6511-6512`). Corrected: "... the folders
  the settings name; `setup-dev` copies the git name and email into it."
- **F13** README:69 says "`devvm prune` removes downloads no machine uses", and README:291
  says "`devvm prune` removes unused ones". Both are incomplete. prune also keeps the image
  of the current `DEVVM_IMAGE` and every image changed in the last 7 days
  (`devvm:5555, 5557-5590`). The old text said "7 days". Corrected: "removes downloads that
  no machine uses and that were not used in the last week".
- **F14** README:160, the `ls` sketch: "4.1G" stands one column too far left. `ls` prints
  USED with `%6s`, right-aligned (`devvm:5521-5524`), which gives `  4.1G` under `USED`.
  The same slip is in `docs/containers.md:18`.
- **F15** Variants named in the body. `product-statement.md` has an axis "where the project
  comes from": an ordinary machine made from a remote (`create --from` without
  `--agent`). The README names it only as the link title "A VM from a remote"
  (README:258). In the text, `--from` appears only together with `--agent`. Corrected: add
  to the agent bullet "Without `--agent`, `devvm -n NAME create --from REMOTE` makes an
  ordinary machine from a remote, also without a checkout here." Two variants of the
  statement are not in the README:
  - volumes on the machine's disk (`DEVVM_MOUNTS` with `type=volume`, `defaults.env:71-79`);
  - a guest given by a cloud image's URL or an OCI reference. This one was dropped on
    purpose (`draft-notes-v3.md`, G3).

  Neither needs to be on the first screen.
- **F16** README:270-272: "`devvm test` ... for a virtual machine after a reset to
  "clean"". A machine made from a remote also needs `--no-reset` (`devvm:6087-6091`).
  Corrected: "for a virtual machine of a checkout after a reset to "clean", otherwise with
  `--no-reset`."
- **F17** A true statement of the old text was dropped with no record: "Most commits in the
  history carry the co-author line of a coding agent." It is not in the draft, not in
  `docs/developing.md`, and not in `draft-notes-v3.md`. Either restore it under "Help,
  development, licence" or record it as dropped.

## Questions about the code itself

- **Q-a** On a host with Docker and without libvirt, setup ends with "Next: ... devvm create
  --backend docker" (`devvm:571-590`). Under the usual Docker, that `create` then refuses
  the default shared checkout (`devvm:4196-4201`). The hint leads into a refusal, as P1
  does. Is that intended?
- **Q-b** There is no check of the processor. On an arm64 host with Podman, `create` would
  build an arm64 container, and `setup-dev` would then install Node.js for linux-x64. Is
  that intended?
- **Q-c** `reset` reverts without a question when it finds no unpushed work, also on a VM
  where `setup-dev` ran after "clean". The Claude Code login is lost without a word.
  Should `reset` say what "clean" predates?

## Checked and found correct

- **The variants.** From the code, devvm comes in these variants:
  - backend: libvirt by default, Podman or Docker;
  - kind: ordinary or agent machine;
  - source: checkout or remote;
  - files: shared, unshared, more mounts or volumes;
  - guest: six short names, or a URL or OCI reference;
  - `--gpu`, for containers;
  - parts of `setup-dev`;
  - size caps.

  The first screen names the backends once ("by default a virtual machine ..., or a
  container ... made by Podman or Docker"). The body names the rest, except for F15. The
  README and `product-statement.md` agree otherwise.
- **First screen.**
  - Debian 13 with 8 cores, 16 GB and 80 GB (`defaults.env:11-13, 49`).
  - `create` shows the size and takes Enter (`devvm:1653-1708`).
  - Names follow project and branch (`devvm:734, 1070-1074`).
  - `destroy` asks first (`devvm:5245-5247, 4325-4327`).
  - The three-line example.
- **Table "The questions".**
  - The pinned build and its sha256 check (`devvm:1304-1335`, `images:5-6`).
  - Size origins (`devvm:1663-1673`).
  - The host key is made on the host, and `StrictHostKeyChecking=yes` (`devvm:4581-4584,
    1421, 1781-1785`).
  - The uid and gid of the host user (`cloud-init/user-data.tmpl:7-17`, `devvm:4247`).
  - `/workspaces/<folder>` (`devvm:1993-1994`).
  - `ls` with `*` (`devvm:5476, 5500`).
  - "is ready" and a failed cloud-init failing `create` (`devvm:4724-4746, 3176`).
  - No reset for a container (`devvm:5037`).
  - The install line per family (`devvm:65-75, 149-166`).
  - Every "By hand" cell has its row in `spares.md` (S1 to S4, S6, S8 to S10, S12, S13; A
    to D), whose source is the other tools' own documentation, counted on paper.
- **"The ways without it".** Rows A to E of `spares.md`. The claim that all four ways
  needed reading outside the tool's own documentation and concepts a first user lacks
  matches its indicator table (lookups outside 3/2/1/3, concepts 6/3/2/3).
- **"Why it exists".** Every motive and quotation traces to an `[answered]` line of
  `why.md`, and the quotations are verbatim:
  - the way before: W1, W2, W4;
  - "actually too capable" and the long quotation: W7;
  - the container as limiting: W8;
  - "some VM that works" and "my repo ...": W17;
  - "mere instructions are a weak safeguard": W15;
  - the barriers passage: W13;
  - most people and "a very easy path ...": W6;
  - the container to go easy on memory (README:241): W40;
  - the agent machine's purpose (README:254-255): W42.
- **The barrier.**
  - `-A` is refused unless `DEVVM_SSH_FORWARD_AGENT=1` is in site.env (`devvm:1866-1882`,
    `defaults.env:21-23`).
  - `create` prints each shared folder and whether it is writable before anything is
    made, for both backends (`devvm:4505, 4079-4084, 4219`).
  - Each folder is served by a virtiofsd running as the user, and `create`, `start` and
    `reset` warn otherwise (`devvm:2219-2227, 2970-2975, 5094, 5288, 5320`).
  - With a container that does not map ids, a writable shared folder is refused and
    nothing is made (`devvm:2159-2212, 4196-4201`).
- **"What using it looks like".**
  - The name `myproject-main`, and that the shell starts in `/workspaces/myproject`
    (`devvm:1807-1812`).
  - The sketch lines of `create_size`, `print_shares` and `next_steps` match the `echo`
    lines word for word (`devvm:1663, 1673, 1681, 2082, 3187`).
  - `cp :report.md` is relative to the home folder (help).
  - The comments on `stop`, `start`, `status` and `destroy`.
  - `save`, `snapshot` and `reset` are refused for containers (`devvm:5358, 5037`, help).
  - `use` and `-n` (help).
- **"Getting it running".**
  - The six host systems: install lines per family (`devvm:54-75`).
  - CI's real machines run on `ubuntu-26.04` (`.github/workflows/tests.yml:64`).
  - The install commands (`install.sh:6-7`). `install.sh` needs no `sudo`, links into
    `~/.local/bin`, prints a hint when that folder is not on the `PATH`, and prints "Next:
    devvm setup" (`install.sh:14, 38-48`).
  - "Nothing was written." (`devvm:434-438`).
  - The `sudo install -d` line (`devvm:541-545`).
  - `ssh-keygen -t ed25519` (`devvm:488-498`).
  - The agent question, word for word, and Enter as yes on a first run (`devvm:473-475,
    501-502`). The refusal that names `--no-agent` (`devvm:4444-4448`).
  - The last line of setup, word for word (`devvm:590`).
  - What `setup-dev` installs and `--parts git,claude` (help, `devvm:6471-6538`).
  - `update` and `version` (`devvm:783-795`, run).
- **"Which kind of machine when".**
  - The VM gets passwordless sudo and Docker (`cloud-init/user-data.tmpl:17-19`,
    `defaults.env:51-56`).
  - No Docker inside a container (`devvm:4220-4229`).
  - The same memory limit for both (`devvm:4234`).
  - `--gpu`: CDI or `--gpus all`, the toolkit required (`devvm:4108-4133`), and refused
    for libvirt with the container way named (`devvm:4403-4406`).
  - `DEVVM_SHARE_WORKSPACE=0`, `push` and `fetch` (help).
  - The agent machine's exclusions (help, `devvm:3182-3186`).
  - The image list (run).
  - `.devvm/` and `devvm init`.
  - `test` exits with the tests' status, and a container needs `--no-reset`
    (`devvm:6086-6089, 6114-6116`).
  - Size caps: site.env or the environment only (`defaults.env:15-19`).
- **"What it does not do or protect".**
  - The network: no setting limits what goes out.
  - The container's kernel, and Docker as root.
  - The Claude login.
  - ssh as the way in.
  - `destroy` keeps the base image and an ordinary machine's host key, and the reason
    (`devvm:5257-5268, 4581-4584, 4340-4341`).
- **Links and sections.** Every anchor into `docs/` matches a heading of
  `grep '^#' docs/*.md` by GitHub's rule. The internal anchors `#getting-it-running`,
  `#the-barrier`, `#which-kind-of-machine-when` and `#what-it-does-not-do-or-protect`
  exist. The section names of the table "Where the rest is" exist, and "Shared folders are
  served as you" is the bold lead at `docs/shared-folders.md:94`. `LICENSE` is MIT.
  `tests/run.sh` runs `private lint unit` by default, none of which needs a machine.
  `devvm --help` works outside a repository (run from `/`).
- **Nothing only specified reads as built.** `--gpu` for virtual machines is said to be
  not built.
- **Dropped from the old text, and where it went:**
  - the passphrase prompt: `docs/usage.md:18-19`;
  - reset does not revert shared folders: `docs/usage.md:47`;
  - the Claude token file: `docs/claude-code.md`, and dropped on purpose (D3);
  - "no command removes that key": dropped on purpose (E4);
  - Ubuntu 24.04 snapshots: dropped on purpose (R7);
  - the AppArmor rule: dropped on purpose (M9);
  - the FORWARD policy: `docs/containers.md:84-90`;
  - subuid and subgid: `docs/prerequisites.md:41`;
  - Rocky's `systemctl start`: `docs/prerequisites.md:18`;
  - `cp` without trust: dropped on purpose (A3);
  - the links to `design/`: dropped on purpose (O4);
  - e2e tests and CI: `docs/developing.md:13, 40-41`;
  - the `.devvm/` files: in a document under `docs/`, but missing from the README's own
    list (F6);
  - the co-author line: F17.

## Which variants each sentence holds for (outside sections named after a variant)

- **First screen.**
  - The size with 80 GB disk is the VM's. "By default" makes that true, because the
    default is a VM.
  - "the project's folder appears in the machine" holds for an ordinary machine. It does
    not hold for the usual Docker, where `create` refuses. Neither the sentence nor its
    heading says so; the barrier section does (README:107-110).
- **Table "The questions".**
  - Rows 1, 2 and 8 name the variant.
  - Row 4 holds for every backend, except that the usual Docker refuses the writable share
    (not said in the row).
  - The other rows hold for every backend.
- **"What using it looks like".** The sketch is a virtual machine's ("snapshot "clean""),
  but the lead-in does not say so. The command list marks `reset` "virtual machine", and
  README:163-165 says which commands are VM-only.
- **"First steps".** This assumes a virtual machine (the packages, the group `libvirt`)
  without saying so (F7).
- **"Keys and logins stay on the workstation".** Holds for every backend and kind.
- **"What it does not do or protect".**
  - The network: every variant.
  - The shared checkout: ordinary shared machines, as the sentence says.
  - The Claude login: ordinary machines. On an agent machine the enrolment decides; this
    is not said, but is not wrong.
  - "Left behind": ordinary machines of every backend, as the sentence says.

## What could not be checked

- GitHub's rendering of the anchors: they were formed by the rule, not rendered.
- Behaviour at run time: containers, GPUs, live snapshots, virtiofsd versions. No machine
  was made.
- That an ssh `-o` option beats a "yes" in `~/.ssh/config`: taken from ssh's
  first-value rule and the code's comment (`devvm:1834-1836`), not run.
- The cells of `spares.md` and its web sources: taken as that file gives them.
- That the publishers update the container images' tags (`images:11-13`).

## Suggestions: true, but probably not needed by the readers

- README:229-231, upgrading from the copy in the data management system repository: R1 never
  had that copy, and the link in "Where the rest is" covers the few who did.
- README:51-55, "walked on paper ... for one task": how the comparison was made. R1 needs
  the result. One clause would do, or the document could hold it.
- README:178, "its tests with real machines run on Ubuntu 26.04": for contributors, not
  for someone deciding whether their host works.
- README:297, "devvm's messages and `devvm --help` name sections by the titles below": this
  explains a mismatch the reader has not met yet, and the messages actually say "README",
  which is a known open point.
- README:241-242, "The author also uses containers to go easy on memory; devvm sets the same
  memory limit for both": the second half cancels the first for a first reader, who gets
  no reason to choose from it.
