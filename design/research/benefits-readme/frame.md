# Frame (step 1)

Proposed by the session (an agent), confirmed by `[stand-in]` (see `field-test.md`, step 1). Not reviewed by a person.

- **The text:** `README.md` of devvm, at upstream main `4d217cf`, 11,946 words (`wc -w`).
- **Where it appears:** the repository's front page on GitHub, `modama-rdm/devvm`, public (`gh api repos/modama-rdm/devvm`: `"visibility": "public"`, description "Manage VMs for development").
- **Readers (to be derived in step 4):** first visitors deciding whether devvm concerns them; users who install it and follow the commands; agents working in or on devvm.
- **Length limit:** at most the old text's length, 11,946 words.
- **What the current text does as a text, which the new one must do too:** says what devvm is; prerequisites per host distribution; installation; configuration (settings, the guest's image); usage of the commands; shared folders; VM names per branch or worktree and long-lived VMs; working without a shared checkout (push and fetch); copying files; a VM from a remote; machines in containers (Podman, Docker, GPU); agent machines; development with Claude Code; test runs; project configuration (`.devvm/`); upgrading from the version in the data management system repository; developing devvm (tests, `act`, hooks); licence (the `LICENSE` file; the text names none: to verify).
- **Its facts** go into the inventory as items to verify; its opening, order and account of devvm are not carried over.
- **Form:** full argumentation, up to the pressure points (steps 1 to 6, step 7 if called for); no draft, no fact checks in this run.
- **Ceiling:** $12 at list price, stop and report at $9.
- **Other sources asked for:** see the stand-in's answer in `field-test.md`.

## The stand-in's answers (step 1)

`[stand-in]`, verbatim in substance (full exchange in `field-test.md`):

- **1** The limit "at most the old length" is weak for 11,946 words: clearly shorter; detail that is cut moves to "Developing devvm" or `design/`, it does not vanish. Add as readers the agents running inside agent machines and the Werkstatt setup that depends on devvm. The must-keep list must include install and prerequisites, the commands, and the test and hook instructions for contributors.
- **2** Ceiling $12, stop at $9: agreed.
- **3** No other sources known (no support threads, user feedback, funder's call or talks); ask the principal about institute mails, chat or slides; without them, mark desires and fears as inferred from code, history and issues.

Changes to the frame from these answers: readers add "agents in agent machines" and "Werkstatt's enrolment, which depends on devvm"; the length limit becomes "clearly shorter than 11,946 words; cut detail moves elsewhere" (no number given; to settle before a draft). Other sources: none; stakeholders are derived and marked so.
