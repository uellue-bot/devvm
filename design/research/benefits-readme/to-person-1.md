I am rewriting devvm's README with the full benefits argumentation and need you once, now; after this you hear from me again when the text is ready. Everything I derived so far is in `design/research/benefits-readme/` (`frame.md`, `why.md`, `readers.md`, `product-statement.md`). "Yes" to an item accepts it as written.

**To confirm**

- **1** The product statement (what devvm is as a whole, taken from the code, not from the current README): "devvm is a command-line tool that makes a Linux machine for the git checkout it is run in, on the developer's own Linux computer, and manages it from then on. By default the machine is a libvirt/KVM virtual machine with Debian 13 and Docker, one per branch or worktree, with the checkout shared into it; it can instead be a Podman or Docker container, run Ubuntu or Rocky, share nothing and get commits by push or from a Git remote, or be an agent machine." Is that devvm? What is wrong or missing?
- **2** The frame: the README becomes short (what devvm is, for whom, what one would do otherwise, the smallest example, installing and first steps for the basic case, which kind of machine when, what it does not protect, links). Everything that is reference (shared folders, containers, agent machines, settings, each host's particulars, developing devvm) moves to `docs/`, one file per area, corrected where the code says otherwise but not rewritten. Agreed?
- **3** The reader I write for first: a developer on a Linux workstation who today runs a project's services, Docker-based tests or a coding agent directly on that workstation or in a devcontainer; knows git, a shell, SSH keys and Docker; has never used libvirt, `virsh`, cloud-init or a shared folder of a virtual machine. Is that the person? Who else must the first screen reach (the other readers are in `readers.md`)?
- **4** For the comparison "the same task without devvm" I would count the first task (a fresh machine with the checkout in it, logged in) three other ways: by hand with `virt-install` and `virsh`; with a devcontainer; with plain `docker run` or `podman run`. Are these what people would really use instead? Is one missing?
- **5** Are there other sources I should read: notes, a talk, a proposal, messages from colleagues who tried devvm?

**What I could not find**

The reasons behind devvm are thin in the record: your own words say that logging in to Claude again and again was annoying and that Claude should "go ham" in a VM, but not what you did before devvm, what went wrong with it, or whom devvm is for besides you. What the README and `design/requirements.md` say about that was written by agents. So, in the order things happened; moments and circumstances are more use to me than reasons:

- **6** How did you run a project's services, its Docker-based tests and a coding agent before devvm, and what did a normal day of that look like?
- **7** When did you first think "this has to change", and what had just happened?
- **8** With what existed (a devcontainer, Docker on the workstation, libvirt by hand): what did you not know, or fear to get wrong?
- **9** Who else is devvm for, and what should they be able to do ten minutes after finding it?
- **10** What do you no longer have to think about since you use it?
- **11** When do you take a VM and when a container; when a shared checkout, when push and fetch, when an agent machine; and what would be lost if only one of each existed?

**For your information**

- **12** At the end I add one line on how this skill fitted to a new file `design/kaizen.md` (the ledger: a short list of notes on how the work with the agents goes, kept apart from the issues), committed on this branch like the rest. The repository is public, so it will hold no details of other projects. Say no if you do not want the file.
