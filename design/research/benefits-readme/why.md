# Why devvm exists: the owner's words

Only the owner's own first-hand words (`[answered]`) and their words as quoted by a text someone else wrote (`[relayed]`). Filed by the session of the benefits run on 2026-12-22 (commit f9c3479); the filing under a heading is the session's, the words are the owner's. Sources: `owner-notes.md` in this folder (the owner's notes for this run, written down 2026-12-18 and 2026-12-22), the owner's commit messages without an agent's trailer, the owner's texts on modama-rdm/devvm as `werkstatt-read` marks them, and `design/requirements.md` (reconstructed by an agent, with the owner's words quoted in it). The requirements have a demand section; these answers are offered for it, and written there only with the owner's word (not given in this run: the owner was away).

## Before

- [answered] "I was running it "bare metal" in VSCode, to my shame. Also started with GitHub Copilot and locally hosted Qwen, which was a dumpster fire. I then moved to devcontainer." (owner-notes.md)
- [answered] "I remember doing some work with libvirt before, but only through a GUI tool […] virt-manager […] It kinda worked, but was still a lot to do until sth was running. That GUI was not a good option on remote systems that I mostly reach via shell." (owner-notes.md)
- [answered] "I do like Docker and in particular Docker Compose for running services. However, there one really has to think what one wants in it, how to run it." (owner-notes.md)
- [answered] Relying on the agent tool's own safeguards: "knowing that mere instructions are a weak safeguard, and maintaining barriers just needs a proper protection domain enforced by battle-hardened code and not sth vibe coded in the last week." (owner-notes.md) — and, added 2026-12-22: "externally enforced barriers instead. So important for both "why this and not just bare metal plus tool's own safeguards"." (owner-notes.md)

## Push

- [answered] Devcontainer: "There I was limited by it being a container while I wanted to work on modama, which needs docker compose and does "many things". I felt that the environment would be come so warped that one couldn't properly judge what was going on." (owner-notes.md)
- [answered] "With devcontainers I didn't like that one had to edit a dense configuration file, and that it didn't have all the necessary commands to manage the life cycle of a devcontainer. I needed docker ps to figure out what was running, docker commands to shut down stuff and prune, and got confused with all the hashes of all the containers running at that time, not only mine." (owner-notes.md)
- [answered] "Also, I was afraid to accidentally misidentify a container and kill an active service or disrupt someone's work." (owner-notes.md)
- [answered] "I don't like docker ps because all of the opaque hashes. I like human compatible names to know what is what!" (owner-notes.md)
- [answered] "Docker Compose only works well if you work on one compose file in one place. Having multiple around so that all kinds of containers run everywhere gets messy quickly." (owner-notes.md)
- [answered] "With libvirt one has to figure out how to reach into the VM, how to get files in and out etc." (owner-notes.md)
- [answered] The moment: "that was me looking at how to set up VMs with libvirt, like my colleague did. I said I just want "some VM that works", my repo and its dependencies, Claude, and tools to manage the VM life cycle." (owner-notes.md)
- [answered] Bare metal: "the uneasy feeling to have given permission, but knowing that now a LOT of things are in reach. Also, I saw Qwen using my colleague's Conda environment when I told it to look for the right conda environment to use. Just a whole mess." (owner-notes.md)
- [answered] "I found these tools to general and actually too capable. That means I need to know and understand what I want from them, how to use them for the purpose of working on code reasonably safely, etc." (owner-notes.md; "these tools": libvirt, docker, podman, devcontainer)
- [answered] "I found it tedious to worry about permissions, limitations etc." (owner-notes.md)
- [answered] "Logging in to claude over and over again was annoying, so it can now use a token" (modama-rdm/devvm#1, pull request text, id PR_kwDOVhIhRM8AAAABMh7HIA, created 2026-11-03, not edited)

## Pull

- [answered] "I wanted to create sth where I could let you work freely without having to constantly worry about maintaining barriers and enforcing rules." (owner-notes.md)
- [answered] "With some experience of bare metal agents, I realized that one really has to surround it with barriers so that one can let it loose and not watch everything it does. That means having anything out of reach that could cause more damage than what one is willing to absorbe." (owner-notes.md)
- [answered] "I wanted sth that is a dedicated tool for getting the isolated environment up to work on some repo, have Claude, and the least amount of fuss -- it should "just work"." (owner-notes.md)
- [answered] "being able to drive libvirt, podman and docker with just one command, passing in a GPU "just like this", and enrolling sth that let's you get started with development right off the bat." (owner-notes.md)
- [answered] "devvm started out as a script to bring up a VM that can run modama." (owner-notes.md)
- [answered] "More to be done with VM in VM where Claude can go ham!" (commit 1b229a0, the owner's, no agent's trailer)
- [answered] "Make sure devvm is self-hosting." (modama-rdm/devvm#1)
- [answered] "So, essentially, "install this thing from there, then follow the instructions and you'll have a working VM where you can go ham with Claude in no time"." (owner-notes.md)

## Anxiety

- Nothing found in the owner's words about what holds a user back from switching to devvm. (The anxieties above concern the before.)

## Habit

- [answered] "pretty much everyone will run bare metal agents unless we show people a very easy path to run them in isolation without needing to be an IT systems engineer." (owner-notes.md)

## For whom, and for whom not

- [answered] "Then I realized that pretty much everyone may want to have sth. Since it is also my mission to be a pathfinder for the rest of the institute and make sure we all work reasonably safely" (owner-notes.md)
- [answered] "A colleague who works with agents, in principle, got uncomfortable after realizing what could happen […], but also not ready to become a containerization and virtualization expert. I hand them the link to devvm and werkstatt, they're like "Bin ich schon drin? Das war ja einfach!" and they work happily ever after with an appropriate level of protection." (owner-notes.md; the German: "Am I in already? That was easy!")
- [answered] "Also, targeted at novice users, i.e. passing hallway test without needing to read up on virtualization on Linux." (owner-notes.md)
- [answered] A colleague "is already using an older version of devvm and seems quite happy with it!" (owner-notes.md)
- For whom not: nothing found in the owner's words.

## The variants

- [answered] "VM: If I need a different kernel for testing, need full root with all capabilities (--privileged essentially), sth that best mimicks the bare metal layer of a machine as a test environment." (owner-notes.md)
- [answered] "Container if I want to go easy on RAM, and to use the host GPU without binding it exclusively to my VM but keep sharing it with users. Also, to make agent isolation available to people without special groups or root privileges. I'm not sure how far that actually works, but "rootless container" sounds right as a tagline!" (owner-notes.md)

## No longer needed

- [answered] "I wanted to create sth where I could let you work freely without having to constantly worry about maintaining barriers and enforcing rules." (owner-notes.md; filed under Pull too)
- [relayed] "logging in to claude over and over again was annoying" (design/requirements.md F11, quoting the owner; the same words as modama-rdm/devvm#1)
- [relayed] On settings: "an important point for a site is to set an upper limit for storage, CPU and RAM to not exhaust the host's resources." (design/requirements.md F10, quoting the owner)
- [relayed] On `devvm cp`: "follow docker here, as far as practical / applicable" (design/requirements.md F14, quoting the owner, 2026-12-02)

## Other words of the owner, not about the why

- [answered] "I think devvm is actually a good case because it became VERY technical, but there's a strong reason to do it like this" (owner-notes.md) — about the README's task: the text has to carry the reason despite the technical depth.
- [answered] "the attempts on the README all focused on "reasonable reasons". However, they didn't capture why to do it with devvm and not straight libvirt, docker, podman, devcontainer, ..." (owner-notes.md)
- [answered] "I also found it socially inappropriate to have an agent act under my name and identity. Hence the idea to give you your own account." (owner-notes.md) — concerns Werkstatt and the agent's account; in devvm it bears on agent machines, which get no git identity or forwarded key of the host's user.
