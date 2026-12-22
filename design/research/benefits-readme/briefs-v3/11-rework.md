# Brief: the rework (step 11), for the rework writer

First read and follow `/home/dev/devvm/.worktrees/why-d/design/research/benefits-readme/briefs-v3/00-rules.md`.

Turn the draft `/home/dev/devvm/.worktrees/why-d/README.md` into the README of devvm, in
place. The person's remarks: none (the owner cannot be reached). The findings: the table at the end of this brief, merged by the session
from its own check (`draft-check-v3.md`, D) and two blind fact checks (`fact-check-v3-a.md`,
a; `fact-check-v3-b.md`, b), each row with what to do. A finding both checkers made is
applied; one a single checker made was checked by the session against its source. You may
read those three files for the corrected wordings, and `product-statement.md`, `why.md`,
`readers-v3.md`, all in
`/home/dev/devvm/.worktrees/why-d/design/research/benefits-readme/`. Line numbers are those
of the draft at commit b3d7ad1.

Keep the first screen (the text before the second heading) within about 250 words: where a
finding asks for a scope there, say "by default" and let the body carry the rest. Keep its
pressure points and examples; change what the findings ask. The tone, from the skill:

- The text's subject is the product as the product statement describes it. A benefit that holds for one variant names that variant as its subject or condition; the first screen says which variants exist before it says what one of them gives.
- Describe what the product does and what each mechanism is for, in the third person. Each benefit is the purpose or effect of a mechanism, shown with its example.
- "You" only in steps the reader follows (installing, first steps).
- Plain claims, each with its basis; "ensure", "guarantee", "never", "always" and superlatives only where the code makes them true; no rhetorical questions or calls to action.
- Mostly gains. Fear only for a big, obvious risk, paired with how the product avoids it.
- Say what the reader does today without the product, plainly and without mocking it, and what of that the product takes off them.
- Why the product exists and what its author wanted is said only from the why's first-hand, relayed and record lines.
- Write for the reader who knows least among those the text is for: a term they do not know is explained where it first appears, or kept off the first screen.
- Show, don't tell: real commands and examples, checked against the code; output only from a source, or as a sketch marked as such.
- Only what is built reads as available; what is specified is named as coming, and a proposal stays out.
- A pressure point is struck by what comes first, by the choice of word, by the example, and sometimes plainly; never all of them on one line.

Check commands, paths and links against the code (`devvm`, `defaults.env`, `install.sh`,
`images`, `./devvm --help`, `docs/`); nothing only specified reads as available; sketches
stay marked. Reread the first screen against `product-statement.md` and `why.md`, then the
whole as R1 of `readers-v3.md`: someone who runs a coding agent on their own Linux
workstation and knows a shell, `sudo`, git and Claude Code, and nothing of virtual machines
or containers. Do not change the documents under `docs/`. Run `tests/run.sh private lint
unit` at the end.

Write `/home/dev/devvm/.worktrees/why-d/README.md` only. Final message: word count of the
README and of its first screen, what became of each row below (number: applied, or not and
why), what you could not check, the test result.

## The findings

| # | From | Finding | What to do |
|---|---|---|---|
| 1 | D1 | First screen 300 words, about 250 asked | Shorten; keep its order and pressure points |
| 2 | a, b | "or hold back from it" (l.11) rests on no line of `why.md` | Drop it; W33: someone who works with agents and became uneasy |
| 3 | a | "what could do real damage kept out of reach" (l.7) claims more than the default gives (writable `.git`, `.devvm/`) | Use the owner's relative words (W13): what could do more damage than one is willing to absorb, kept out of reach |
| 4 | a (checked) | "By default that folder, the git name and email, and nothing else" (l.19, l.96-98): name and email are copied by `setup-dev`, not shared; a linked worktree also shares the main repository's git directory | First screen: "by default the project's folder and nothing else of the home folder"; body: the worktree case, and that `setup-dev` copies name and email |
| 5 | a (checked, `devvm:1853-1885`) | l.92-95: a "yes" for agent forwarding in the user's ssh configuration is overridden by devvm's options, not refused; refused are `-A` (unless allowed), `-X`/`-Y`, a local command, and a `ForwardAgent` line naming an agent socket | Reword the barrier's first bullet accordingly |
| 6 | a (checked, `docs/shared-folders.md:155`) | "Root in a virtual machine is not root on the workstation's files" (l.100) holds only with virtiofsd 1.13 or later; Ubuntu 22.04 and 24.04 hosts have older ones, and devvm then warns | Put the condition in the bullet's first sentence, naming those two hosts |
| 7 | a, b | "What it does not protect" names hooks and git settings, not `.devvm/config.env` and `.devvm/commands.sh`, which devvm loads on the workstation at every command (`docs/shared-folders.md:77-83`) | Add them to that bullet |
| 8 | a, b | First steps l.196-201 hold only where neither Podman nor Docker is installed; with one of them `setup` does not stop for the VM packages and ends with `devvm create --backend podman` or `docker` | Say so in step 1 in one or two sentences, with the link to "Machines in containers" |
| 9 | a | With the usual Docker, `create` refuses the default writable shared checkout | In step 1's container sentence name Podman as the way without administrator rights; the barrier's last bullet covers Docker |
| 10 | a (checked, `devvm:3197`, `devvm:6549`) | "the login is kept in the machine" (l.225): `reset` returns to "clean", taken before `setup-dev`, and so removes Claude Code, its login and the git identity; devvm suggests `devvm snapshot dev` and `devvm reset dev` | Add after step 4: a snapshot `dev` keeps that state; `reset dev` returns to it (virtual machine only) |
| 11 | b | `create` does not take "clean" on a host whose QEMU cannot snapshot a running VM with a shared folder (Ubuntu 24.04), and says so | One clause where "clean" is introduced |
| 12 | b | The `create` sketch (l.128-138) is a virtual machine's, unsaid | Say so in the sketch's lead line |
| 13 | a, b | "devvm shows the remote's `.devvm/` folder" (l.256): it lists the files and the command that prints them, and asks when the content is not yet trusted or changed | Reword |
| 14 | b | Podman "needs neither administrator rights nor a special group" (l.239): it needs entries in `/etc/subuid` and `/etc/subgid` (`docs/prerequisites.md`) | Add that condition, with the link |
| 15 | b, a | "The author also uses containers to go easy on memory" (l.241) makes W40 a habit | In W40's sense ("if I want to go easy on RAM") or drop with the memory-limit sentence |
| 16 | b | "The barrier is the point of it" (l.82): W20 names the owner's strong reason as one command for libvirt, Podman and Docker, a GPU passed in, and a set-up to start developing at once | Give W20 its place beside the barrier; no ranking |
| 17 | b | The development-container row "among the containers of everyone" (l.41-42) holds for Docker | "with Docker, among the containers of everyone on the workstation" |
| 18 | b | `devvm ls` also lists other users' virtual machines, l.66 | No claim that it lists only one's own |
| 19 | b | "which its publisher updates" (l.263): devvm builds the container's image once and does not pull again (`docs/containers.md`) | Say what the document says |
| 20 | b | "the site's own set-up for that account" (l.255): the help says "the site's enrolment" | Use the help's word, explained |
| 21 | b | "Shared folders are served as you" is bold text in `docs/shared-folders.md`, not a heading | Say so in the table |
| 22 | a | `reset` asks only when it finds unpushed work (l.151) | Reword |
| 23 | a, b | `prune` keeps images used in the last 7 days | Say so, as the help does |
| 24 | a, b | `create --from` without `--agent` (an ordinary machine from a remote) is not named | One clause in the agent-machine bullet |
| 25 | a | `test` on a machine from a remote also needs `--no-reset` | No change; `docs/usage.md` has it |
| 26 | a | x86-64 is not checked by devvm; it follows from the x86-64 system images | Reword |
| 27 | a | The `ls` sketch's "4.1G" is one column off | Align it in the README |
| 28 | D2, a | "walked on paper" paragraph (l.51-55) | Keep the conclusion; drop the method |
| 29 | D3 | "devvm is for repositories you trust" (l.268) | Third person |
| 30 | D4 | "a repository on a server" (l.207-208) | "a Git remote (a repository's address, such as one on GitHub)" |
| 31 | b | `--image` by URL or OCI reference not named | No change; the linked document has it |
| 32 | b | Hosts named as six versions; the code works by family | No change |
| 33 | a | The old line on agents' co-author lines dropped | No change; for the hand-over |
