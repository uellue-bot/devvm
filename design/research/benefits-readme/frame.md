# Frame (step 1): devvm's README

By the session (Fable 5.2), 2026-12-18. A proposal until the owner confirms it in the round of step 6.

Form taken: the full benefits argumentation (the owner's yes and a ceiling of $50 were given with the task; stop and report at $38). Every step's output is in this folder, `design/research/benefits-readme/`; each sub-agent's brief is in `briefs/`. Everything is counted on paper; no ranking.

## The text

- **Which:** `README.md` at the root of the repository, branch `why-b` made from `upstream/main` at f9c3479.
- **Where it appears:** as the front page of `github.com/modama-rdm/devvm`, and as a file in every clone (`install.sh` installs devvm from a clone, so every user has it on disk). The repository is public (`gh repo view modama-rdm/devvm --json visibility`: `PUBLIC`); its description there is "Manage VMs for development".
- **Public:** yes. The first reader is a visitor who has not yet decided to read on.

## What the current text does as a text

The current README has 12 645 words (`wc -w`), 202 of them before the second heading, in 19 sections. As a text it does these things, and the new one does them too, in the README or in a document the README links:

| What the text does | Where today (heading) |
|---|---|
| Says what devvm is | the opening, before "Prerequisites" |
| Prerequisites on the host, per host family | "Prerequisites" |
| Installing, updating, the version | "Installation" |
| Setting it up: where settings live, their order, the limits of a site | "Configuration", "The guest's image" |
| First steps: create, log in, reset, destroy | "Usage" |
| Reference per area: shared folders; VM names and long-lived VMs; push and fetch; copying files; a VM from a remote; machines in containers; agent machines; Claude Code; test runs; project configuration | one section each |
| Upgrading from the predecessor | "Upgrading from the version in the data management system repository" |
| How devvm is developed and tested | "Developing devvm" |

Not in the current text: the licence (the repository has `LICENSE`, MIT; the README does not name it), where to get help or report a problem, and what one would use otherwise beyond the half sentence "Like a devcontainer, but a whole machine". The new text adds the first two as one line each, since a README's reader looks for them; the third is the statement of need, from the why and the comparison of step 7.

## What moves

No length limit is taken from the old text. The new README holds what a reader needs to decide and to get started: what devvm is, whom it is for and what they would do otherwise, the smallest example, prerequisites and installing for the basic case, the first steps, which variant when, what it does not protect, and where the rest is. What is reference (every option, every case, every host family's particulars) moves to documents of its own under `docs/`, one per area, linked from the README. The outline (step 9) names each document. A document that only moves is corrected where the inventory finds the old text wrong, and is not written anew in this run.

## What is not carried over

The current text's facts go to the inventory (step 2) to be verified against the code. Its opening, its order and its account of what devvm is are not carried over: the product statement (step 5) comes from the code.

## Who wrote the current text

Every line of the current opening is from a commit with an agent's `Co-Authored-By` trailer except the heading (`git blame -L1,19 README.md`); 111 of the 121 commits on `upstream/main` carry such a trailer. So the current text is an agent's wording that the owner committed: a list of facts to verify, not the owner's words.
