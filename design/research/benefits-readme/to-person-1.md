I am rewriting devvm's README as a whole with the full benefits argumentation (the long form of the kaizen skill `benefits`; you agreed to it with a ceiling of $60). This is the one round of questions; after it you hear from me again with the finished text. Short answers are fine, "ok" where nothing is wrong. Everything is in `design/research/benefits-readme/` on the branch `why-pilot`; nothing is pushed.

**To confirm**

- **1** What devvm is (the "product statement": one sentence a stranger could repeat, taken from the code): *devvm is a command-line tool that gives a git checkout a machine of its own on a Linux workstation: by default a KVM virtual machine, or a Podman or Docker container, made with one command, with the checkout shared into it and none of the workstation's credentials.* The current README opens with "libvirt/KVM virtual machines" and names neither containers, machines from a remote, nor agent machines. Right as a whole? (`product-statement.md` has the variants and eight differences to the current text.)
- **2** The frame: the README stays the repository's front page and I treat it as public. The first screen becomes short; each area keeps its heading with a summary and its commands, and the detail (every option, refusal and measurement) moves to one file per area under `docs/`. I would add one line each for the licence (MIT) and where to report a problem. OK, or keep everything in one file?
- **3** The readers (`readers.md`, 13 of them). I write for a developer on a Linux workstation who knows git, ssh and Docker, runs the project's services and tests on the workstation or in a devcontainer, and has never made a libvirt VM by hand or written cloud-init. Is that the reader who knows least, and is someone missing?

**What the repository does not tell me**

The record says what devvm does and quotes you on many decisions, but hardly anywhere why it was started or what came before it (the "why" is thin: no moment that started it and no "for whom" in your own words; "devcontainer" is the only alternative named). Without your answers the README states no motive of yours. Please tell me what happened, not what makes devvm better:

- **4** Before devvm, how did you run modama's `deploy/` services and its Docker tests, and where did Claude Code run? What did a normal day of that look like?
- **5** When did you first think "this has to change", and what had just happened?
- **6** With what existed then (a devcontainer, Docker on the workstation, a VM by hand, anything else you tried), what did you not know or fear to get wrong?
- **7** Who else is it for, and what should they be able to do ten minutes after finding it?
- **8** What do you no longer have to think about since you use it?
- **9** Are there other sources I should read: notes from the colleagues who tried it, messages, a talk? I read the code, the help, `design/`, the commit history and upstream issues and pull requests 8, 16, 17, 21, 23, 28, 30 and 38; not the issues on the bot's fork and not the sessions the requirements quote.

One thing to know: the skill wants one line in a ledger file under `## Skill friction` at the end. devvm has no ledger; I will propose the line in the hand-over and create no file unless you say so.
