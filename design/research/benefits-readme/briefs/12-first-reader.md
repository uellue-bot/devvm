# Brief: first reader (step 12)

Rules: read only the two files this brief names. Run nothing except `date`. Write only the file
named at the end. Start no sub-agents, fetch nothing from the web, change nothing else.

You are a developer (or research software engineer) on a Linux workstation on which you may use
`sudo`. You work on a project in a git repository whose services and tests need Docker, system
packages or root. Today you run them directly on the workstation (your user is in the `docker`
group, `sudo apt install` as needed) or in a container made for the project, and you sometimes let
a coding agent work on the project. You know the shell, git (branches; worktrees by name), `ssh` to
a server with the key you have, Docker at the level of `docker run` and `docker compose up`, and
`apt`. You have never made a virtual machine from the command line, never used libvirt, `virsh` or
`virt-install`, never written cloud-init data, never picked or verified a cloud image, never shared
a folder into a virtual machine, never taken a snapshot from the command line. Nobody confirmed
this profile; it is assumed.

Someone sent you a link. Read only the first screen (the text before the second heading, that is
before the first line starting with `## `) of `/home/dev/devvm/.worktrees/why-a/README.md`, once
(find the line number of the second heading first and read only up to it), and answer in your own
words, before reading on: **1** what is this; **2** is it for someone like you, and how can you
tell; **3** what would you do today without it, and what would that cost you; **4** what would you
do next. Note every term you did not know.

Then read on to the first steps (the section "A first machine"; you may read the section between
it and the first screen on the way) and go through them without running anything: per step, will
you know what to do, and will you know it worked; count the load indicators as
`/home/dev/skills/.worktrees/run-v2/plugins/kaizen/references/load-indicators.md` says, against
what you know. Do not read the research folder (`design/`), the files under `docs/` or the code.
Mark each event as caused by the text (a term not explained, a step out of order, a missing line)
or by the product (a question it asks, a default); only the first can be mended in the text.

Write `/home/dev/devvm/.worktrees/why-a/design/research/benefits-readme/first-reader.md`: your four
answers, written before you read on; the unknown terms, those of the first screen first; the
indicator table for the first steps with each event and its cause; where you would have stopped
reading, and why. Final message: the same in short, and the minutes you worked.
