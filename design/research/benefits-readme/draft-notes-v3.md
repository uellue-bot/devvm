# Notes on the draft of the README (third version of the skill)

Step 10 of the benefits argumentation, by the drafter, 2026-12-22. Not reviewed by a
person. The README was written anew from `product-statement.md`, `why.md`, `spares.md`,
`readers-v3.md`, `arguments.md` with `arguments-checked.md`, `outline-v3.md`,
`inventory.md` and `frame.md`, and from the code (`devvm`, `defaults.env`, `install.sh`,
`images`, `./devvm --help` and `./devvm images`, both run). The README that was there was
not opened before it was replaced. Of `docs/` were read: `prerequisites.md` in full; the
headings of all eight files; `usage.md` lines 1-135, 173-190 and 262-275;
`containers.md` lines 1-40; `claude-code.md` lines 1-30; `shared-folders.md` lines 5-60;
`configuration.md` lines 53-84; `remote-and-agent-machines.md` lines 79-100;
`developing.md` lines 1-30. The rest of `docs/` was not read.

## Left out of the README, and why

Of the arguments:

- **E4 in part** (the host key that `destroy` keeps): said under "What it does not do or
  protect" as "the identity key of an ordinary machine"; that no command removes it is
  left out, as a detail for the reference.
- **A3** (`cp` copies out without trusting the machine: links, setuid bits, ownership):
  left out; `cp` appears as one command in the example. The detail is in `docs/usage.md`,
  "Copying files", and R1 has no word for setuid.
- **A1**: kept, in R1's words (an administrator in the machine cannot leave files of the
  workstation's administrator); setuid programs and device nodes are left to
  `docs/shared-folders.md`. Its scope is given as "the default backend" and the helper's
  version; that it also needs libvirt's system connection and devvm not run as root is
  left to the document.
- **A5**: said as corrected (a user's own cap); nothing on administrators.
- **C9's limit** ("not every error names its fix"): not said; the README claims the named
  fix only for the stops of `setup` that it lists.
- **F9's limit** (on a host with neither libvirt nor a container tool, setup prints
  libvirt's line only): not said as such; the container way is named in "Which kind of
  machine when" and in the first sentence.
- **W8, W9, W10, W11, W12, W14, W16** (the owner's single experiences): only W7, W13, W15,
  W17, W6 are quoted, and W1, W2, W4, W8 paraphrased in one sentence each. W14 names a
  colleague's environment and stays out (Q6). W34 ("pathfinder for the rest of the
  institute") and W33's quotation stay out for the same reason.
- **W42** (why agent machines: an agent should not act under its user's name): said as
  what an agent machine is for, without the owner's words and without Werkstatt (Q1 of
  `why.md` is open).
- The counts of `spares.md` (steps, lookups, documents): not given as numbers; its own
  text says a single count does not carry. The README says each way "was walked on paper"
  and names the kinds of effort.

Of the inventory, by area (what is not in the README is in the linked document, unless
said otherwise):

- **I**: I2, I3, I6 in part, I7, I8 (re-run updates, foreign file, `--version`, symlink).
- **S**: S2 named as behaviour ("Nothing was written."); S3, S4, S6 to S9, S11 to S14 left
  out (re-running setup, layers of settings, site-only lines).
- **N**: N5 to N7 (precedence, uniqueness across backends, name check).
- **C**: C6 (`--no-wait`, `wait`), C8 to C13, C16 in part (passwordless sudo is not said;
  "full administrator rights inside" is), C17, C19 in part.
- **G**: G3 (image by URL), G5, G6, G8 to G10; G7 (`@docker` per family) is only "Docker
  and Docker Compose inside".
- **L**: L2, L7, L8, L10 (`ip`), L11.
- **R**: R1's options, R4 to R9; R7 (no live snapshot with a share on Ubuntu 24.04, C3
  corrected) is not in the README: it is in `docs/prerequisites.md` and `docs/usage.md`.
  The sketch of `create`'s output shows the line with "clean"; a reader on Ubuntu 24.04
  gets another line. A candidate for one sentence, left to the reviewer.
- **X**: X5 to X9.
- **M**: M3 to M5, M7 to M9 (the AppArmor rule that `create` may ask for on Ubuntu
  26.04, spares "(cond.)"), M11 to M14. M9 is a stop a first user on Ubuntu 26.04 meets
  and is not in the README's first steps: the message names its fix, and the document
  holds it. A candidate for one line.
- **W**: W2, W4, W6, W7.
- **T**: T3 to T6 beyond "with `--no-reset`" for a container.
- **P**: P5; P2 and P3 only as "set-up script and extra commands".
- **F**: F2, F4 to F9.
- **A**: A3 to A13 (the mark, enrolment options, tokens, `add-work`).
- **K**: K2 to K6, K11, K12, K14, K15.
- **D**: D3 (shared Claude token), D4 to D8.
- **U**: U2 to U10 as items; U1 is in "First steps".
- **Q**: Q3 to Q8; "its tests with real machines run on Ubuntu 26.04" is from Q3 and
  `.github/workflows/tests.yml:64`.
- **O**: O4 (`design/`) is not linked.
- **Z**: Z1 named as not built; Z2 to Z13 left out (proposals, or documented and not
  verified). Z12 shows in the wording of the prerequisites: the README does not say the
  six host systems "are supported", but that devvm has install lines and checks for
  them and where its tests with real machines run.
- **How to cite**: left out, as the outline says.

## Facts not confirmed in the code

- **The ways without devvm** ("The ways without it", the column "By hand" of the table):
  from `spares.md`, which was counted on paper from the other tools' help and
  documentation. Nothing of it was run or checked here.
- **"For a container the distribution's own image, which its publisher updates"**: from
  the comment in `images:11-12` and V6 corrected; the registry was not asked.
- **"This needs the NVIDIA Container Toolkit"**, and that `--gpu` does not take the GPUs
  from other users: from F12 corrected and `docs/prerequisites.md`; the code of
  `container_gpu_args` was not read by the drafter.
- **Version 1.13 of virtiofsd**: from the inventory (M6) and `spares.md`; the line of the
  code was not read by the drafter.
- **"refuses a connection for which the user's own ssh configuration would switch one
  on"**: from the inventory (X3) and C2 corrected; `ssh_check_forwarding` was not read by
  the drafter.
- **"A container ... has ... no Docker inside"**: from the inventory (K8).
- **"`fetch` brings the machine's branches back under the machine's name"**: from the help
  text (`fetch the VM's branches into the host as <name>/*`) and V4 corrected.
- **"the login is kept in the machine"** (Claude Code): from `docs/usage.md`, "Long-lived
  VMs" ("its ... Claude Code login stay"), not from the code.
- **The sketch of `create`'s output**: the lines are the `echo` lines of `create_size`
  (`devvm:1663-1681`), `print_shares` (`devvm:2082`) and `next_steps` (`devvm:3172-3189`)
  with example values; it is marked as a sketch, and what is printed between them was
  not looked up. The table of `devvm ls` is copied from `docs/containers.md`.
- **"`devvm setup-dev --parts git,claude` installs only the two named"**: from the help
  text ("a NAME without a sign means only the parts named"); not run.
- **`install.sh` "ends with `Next: devvm setup`"**: holds while no site settings exist
  (`install.sh:48`), which is the first install the README describes.
- **The anchors of the links into `docs/`** (`#installation`, `#the-guests-image`,
  `#project-configuration`, `#test-runs`, `#a-vm-from-a-remote`, `#agent-machines`,
  `#without-a-shared-checkout-push-and-fetch`,
  `#upgrading-from-the-version-in-the-data-management-system-repository`): formed by
  GitHub's rule from the headings as `grep '^#' docs/*.md` shows them; not rendered.
  "Shared folders are served as you" is bold text in `docs/shared-folders.md:94`, not a
  heading, so its link goes to the document.

## For the reviewer

- The first screen has 300 words by `wc -w` with the heading, the markup, the link
  targets and the three-line example; its prose is about 265 words. The brief asks for
  at most about 250.
- The first screen uses "ssh" only as part of the command `devvm ssh`, and "container"
  and "virtual machine" each with a gloss in the same sentence.
- "backend" first appears under "The barrier", explained there; `libvirt` first appears
  as the name of a group in "First steps", explained there.
- The quotations under "Why it exists" are the owner's words from `why.md` (W7, W13, W15,
  W17, W6); "too general" is given outside the quotation marks because the note spells it
  "to general".
- `tests/run.sh private lint` was not run by the drafter (the brief allows `unit` only).
