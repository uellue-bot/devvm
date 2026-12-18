Find out why the kaizen skill `benefits` produced a README for devvm that misrepresents the product, and propose changes to the skill that avoid this whole failure mode, not only this instance. Read only: change no file in the repositories, commit nothing, check out nothing, post nothing. Write your result to /tmp/claude-20335/-opt-werkstatt-claude-home/bcc1711c-7d22-4638-8884-a5866c7b05ed/scratchpad/rca/analysis.md.

## The symptom

devvm is a tool for development machines with three backends: libvirt/KVM virtual machines, Podman containers and Docker containers (the container backends were added in modama-rdm/devvm#30). The README the skill produced (/home/dev/devvm/.worktrees/readme-benefits/README.md) presents devvm as a VM tool: the first screen never says there are three backends, containers appear as one link among five, and many claims stated in general hold only for VMs (snapshots and `reset` as the safety net, "a whole machine", "no docker group needed", a read-write shared checkout, disk size). The project's owner noticed at once. A Sonnet check with line numbers: /tmp/claude-20335/-opt-werkstatt-claude-home/bcc1711c-7d22-4638-8884-a5866c7b05ed/scratchpad/rca/sonnet-backends-check.md. The owner's words: "This was a test of the skill, and it really bombed here. … this is a symptom that points at sth not working right in the benefits skill, and with 5 why we need to figure out where it went wrong and how we can fix it in such a way that it not only fixes devvm, but the entire failure mode is generally avoided."

## The material

- The skill: /home/dev/skills/.worktrees/benefits/plugins/kaizen/skills/benefits/SKILL.md, its references `plugins/kaizen/references/desires.md` and `benefits-briefs.md` in the same worktree, and the worked example `design/research/benefits-werkstatt-readme/` there (the run on Werkstatt's README that the skill was distilled from, with the principal present).
- The devvm run, every step with its brief and output: /home/dev/devvm/.worktrees/readme-benefits/design/research/benefits-readme/ (start with `field-test.md`; then `frame.md`, `stakeholders.md`, `inventory.md`, the statements, ratings, `pressure-points.md`, the drafter briefs, `draft-*.md`, `rework-report.md`, the fact checks). The person's decisions were taken by stand-in sub-agents in this run (an unattended field test); the briefs say so.
- For contrast, the run on the skills repository's README, which went better: /home/dev/skills/.worktrees/readme-benefits/design/research/benefits-readme/ (its `field-test.md` first).
- devvm itself for the facts: its `design/requirements.md`, `design/spec.md`, upstream main's README (`git -C /home/dev/devvm show upstream/main:README.md`), the git log (`git -C /home/dev/devvm log upstream/main --oneline`).

The session's first guesses, to test rather than adopt: the assumed stakeholders contained no one for whom containers are the reason to use devvm; the drafter brief told the writer to keep everything the current README does, so it inherited main's VM-first opening (main predates the container backends in its structure); the fact checks test each claim's truth, not its scope; containers were in the inventory (about 40 mentions) and in 59 statements but none became a pressure point.

## The method

1. Trace the containers through every step: where they were present, where they lost weight, and by what rule of the skill or brief. Quote file and line.
2. Ask "why" from the symptom down at least five levels, and branch where there is more than one cause. Stop each branch where the cause lies in the skill's text or method (something a change to the skill can fix), not in the model's chance behaviour.
3. Name the general failure mode in a sentence that does not mention devvm, containers or READMEs. Then find two or three other plausible instances of it in other projects or other text types the skill serves (pull request descriptions, release notes, documentation, pitches) to test that the name is general and not just a relabelling of this case.
4. Invert: for the failure mode, what would a process need so that it cannot happen, or is caught before the person sees the draft? Consider where the person is the right check and where a mechanism is (the skill runs unattended in field tests, but normally the person is present at its gates). Prefer one change at the root over several patches downstream; say which candidate changes you rejected and why.
5. Check your proposals against the Werkstatt run and the skills run: would they have changed anything there (cost, extra questions to the person), and would they have caught this in devvm?

## The result

`analysis.md`: the trace (short, with references); the why tree; the failure mode named, with its other instances; the proposed changes to the skill as concrete edits (which file, which section, the new text or the exact change), each tied to the cause it removes, with its cost per run; what you rejected; how to test the change (an eval case or a field test that would have failed before and passes after). Also say plainly whether anything in the devvm run is a failure of the stand-ins (which a present person would have caught) rather than of the skill, and what that means for unattended runs.

Final message, under 20 lines: the failure mode in one sentence, the root cause, the two or three most important changes, and the file path.
