# Notes of devvm's owner, for whoever rewrites the README

Written down from what the owner said on 2026-12-18, word for word (typing included); the bold lines are the questions they were answering. They are the owner's own first-hand words. The owner is away and cannot be asked further. Some passages speak of related tools of the same owner (a setup for agent machines); they are left in where they explain devvm.

"For that reason the attempts on the README all focused on "reasonable reasons". However, they didn't capture why to do it with devvm and not straight libvirt, docker, podman, devcontainer, ... For me the reason was that I found these tools to general and actually too capable. That means I need to know and understand what I want from them, how to use them for the purpose of working on code reasonably safely, etc. Also, once I worked with Claude more I found the chat interface not very suitable to work on code, and I also found it socially inappropriate to have an agent act under my name and identity. Hence the idea to give you your own account. Also, I found it tedious to worry about permissions, limitations etc. I wanted to create sth where I could let you work freely without having to constantly worry about maintaining barriers and enforcing rules. I could go on, but I think you understand what I mean."

"I think devvm is actually a good case because it became VERY technical, but there's a strong reason to do it like this -- in particular being able to drive libvirt, podman and docker with just one command, passing in a GPU "just like this", and enrolling sth that let's you get started with development right off the bat."

**How did you let an agent work on code before devvm?**

"I was running it "bare metal" in VSCode, to my shame. Also started with GitHub Copilot and locally hosted Qwen, which was a dumpster fire. I then moved to devcontainer. There I was limited by it being a container while I wanted to work on modama, which needs docker compose and does "many things". I felt that the environment would be come so warped that one couldn't properly judge what was going on. With devcontainers I didn't like that one had to edit a dense configuration file, and that it didn't have all the necessary commands to manage the life cycle of a devcontainer. I needed docker ps to figure out what was running, docker commands to shut down stuff and prune, and got confused with all the hashes of all the containers running at that time, not only mine. Also, I was afraid to accidentally misidentify a container and kill an active service or disrupt someone's work. With some experience of bare metal agents, I realized that one really has to surround it with barriers so that one can let it loose and not watch everything it does. That means having anything out of reach that could cause more damage than what one is willing to absorbe."

**Was there a moment when you said "enough, I'll build something"?**

"that was me looking at how to set up VMs with libvirt, like my colleague did. I said I just want "some VM that works", my repo and its dependencies, Claude, and tools to manage the VM life cycle. Specifically, devvm started out as a script to bring up a VM that can run modama. Then I realized that pretty much everyone may want to have sth. Since it is also my mission to be a pathfinder for the rest of the institute and make sure we all work reasonably safely, I realized that pretty much everyone will run bare metal agents unless we show people a very easy path to run them in isolation without needing to be an IT systems engineer. So, essentially, "install this thing from there, then follow the instructions and you'll have a working VM where you can go ham with Claude in no time"."

**"Too general and too capable": what did you not know, what did you fear getting wrong?**

"I do like Docker and in particular Docker Compose for running services. However, there one really has to think what one wants in it, how to run it. Docker Compose only works well if you work on one compose file in one place. Having multiple around so that all kinds of containers run everywhere gets messy quickly. I don't like docker ps because all of the opaque hashes. I like human compatible names to know what is what! I remember doing some work with libvirt before, but only through a GUI tool (what was that called again?). It kinda worked, but was still a lot to do until sth was running. That GUI was not a good option on remote systems that I mostly reach via shell. With libvirt one has to figure out how to reach into the VM, how to get files in and out etc. I wanted sth that is a dedicated tool for getting the isolated environment up to work on some repo, have Claude, and the least amount of fuss -- it should "just work". Also, targeted at novice users, i.e. passing hallway test without needing to read up on virtualization on Linux."

The GUI tool: "yes, it was virt-manager indeed, thx!"

**When a VM, when a container, and what would be lost with only one?**

"VM: If I need a different kernel for testing, need full root with all capabilities (--privileged essentially), sth that best mimicks the bare metal layer of a machine as a test environment. Container if I want to go easy on RAM, and to use the host GPU without binding it exclusively to my VM but keep sharing it with users. Also, to make agent isolation available to people without special groups or root privileges. I'm not sure how far that actually works, but "rootless container" sounds right as a tagline!"

Checked by the session on modama-rdm/devvm main (f9c3479): `--backend podman` runs as the user without root (README, "Machines in containers"; `tests/e2e/containers.sh` runs it on real Podman); Docker needs the group `docker`.

**What did the worrying about barriers look like before Werkstatt?**

"the uneasy feeling to have given permission, but knowing that now a LOT of things are in reach. Also, I saw Qwen using my colleague's Conda environment when I told it to look for the right conda environment to use. Just a whole mess. Also knowing that mere instructions are a weak safeguard, and maintaining barriers just needs a proper protection domain enforced by battle-hardened code and not sth vibe coded in the last week."

**Who reads the README, and what do they do in the ten minutes after?**

"A colleague who works with agents, in principle, got uncomfortable after realizing what could happen (see our FMEA...), but also not ready to become a containerization and virtualization expert. I hand them the link to devvm and werkstatt, they're like "Bin ich schon drin? Das war ja einfach!" and they work happily ever after with an appropriate level of protection. [A colleague], btw, is already using an older version of devvm and seems quite happy with it!"

**Added on 2026-12-22, on "mere instructions are a weak safeguard":**

"That is more sth "working with agents" in skills, but belongs in both devvm and werkstatt why it is built that way -- externally enforced barriers instead. So important for both "why this and not just bare metal plus tool's own safeguards"."
