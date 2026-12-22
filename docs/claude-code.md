# devvm: development with Claude Code

Part of the documentation of [devvm](../README.md). This text was moved here from the README, with its links adjusted and two corrections; where it names another section in quotes ("Agent machines", "Usage"), the README lists under "Where the rest is" which file holds it.

## Development with Claude Code

```
git worktree add -b my-feature ../myproject-my-feature
cd ../myproject-my-feature
devvm create
devvm setup-dev                   # git name/email from the host, installs Claude Code
devvm snapshot dev                # optional: a baseline with Claude Code
devvm ssh                         # starts in the workspace; then: claude
```

`setup-dev` installs `xvfb`, `xterm`, `xdotool` and `imagemagick` (on Rocky from EPEL
and CRB, which it enables; Rocky 10 has no Xvfb and no xdotool, and `setup-dev` says
so), which let an agent drive a terminal and judge it by screenshots (the `hallway-test`
skill of the kaizen plugin), and Claude Code with the official installer
(`https://claude.ai/install.sh`) into `~/.local/bin`, then the `kaizen` plugin (skills for
requirements, walk-throughs, hallway tests and debriefs) from the `uellue/skills`
marketplace, at user scope. It also installs the two companions kaizen recommends:
[Matt Pocock's skills](https://github.com/mattpocock/skills) (`mattpocock-skills`, at
user scope; its `code-review` skill shares the name of Claude Code's built-in
`/code-review`, call it as `/mattpocock-skills:code-review`) and
[OpenSpec](https://github.com/Fission-AI/OpenSpec) (`openspec`, from npm), with
Node.js 22 LTS from nodejs.org (checksum verified) in `~/.local`, since the
distributions' is too old. OpenSpec's telemetry is turned off with `OPENSPEC_TELEMETRY=0` in `~/.bashrc`.
`setup-dev` also puts `~/.local/bin` and `~/bin` on the `PATH` in `~/.bashrc`, so that
shells started after it find these tools, including `devvm ssh CMD` and shells from a
login made before `setup-dev` created `~/.local/bin` (Debian adds it only at login, if it
exists then). A shell that is already open keeps its `PATH`; open a new one. On an agent
machine, `setup-dev` runs the site's enrolment instead, which decides the `PATH` there.
`setup-dev` does not run `openspec init` in your project. Log in on the first start of
`claude` in the VM; that login is stored in the VM only. Claude's commits appear in the
worktree on the host right away; review them there and push upstream from the host.

By default `setup-dev` installs all of this. To install only some of it, name the parts
with `--parts`, or in `DEVVM_SETUP_DEV_PARTS` (in `site.env`, a project's
`.devvm/config.env` or the environment; `--parts` is read after it). The parts:

| Part | What it installs |
|---|---|
| `git` | `user.name` and `user.email` from the host's git config |
| `screenshots` | `xvfb`, `xterm`, `xdotool`, `imagemagick` |
| `claude` | Claude Code, and the token of `DEVVM_CLAUDE_TOKEN_FILE` (below) |
| `kaizen` | the `kaizen` plugin; needs `claude` |
| `mattpocock` | Matt Pocock's skills; needs `claude` |
| `openspec` | Node.js and OpenSpec |

A list is comma-separated and read from left to right: `-NAME` leaves a part out, `+NAME`
adds one, and a name without a sign means only the parts named; `default` and `all` name
the whole set.

```
devvm setup-dev --parts git              # only the git identity
devvm setup-dev --parts -screenshots     # everything but the screenshot tools
devvm setup-dev --parts -claude          # without Claude Code, kaizen and Matt Pocock's skills
echo 'DEVVM_SETUP_DEV_PARTS="$DEVVM_SETUP_DEV_PARTS,-openspec"' >> .devvm/config.env
```

Before it installs anything, `setup-dev` prints what it installs, what it leaves out and
where the choice came from, e.g. `setup-dev installs: git, screenshots, openspec (not:
claude, kaizen, mattpocock; from --parts -claude)`. Leaving out `claude` leaves out the
two plugins too, and naming a plugin installs `claude` with it; `setup-dev` says either.
A list that names a plugin and leaves out `claude` (`--parts kaizen,-claude`) stops before
anything is installed. An unknown name stops too, and the message lists the parts. On an
agent machine, `--parts` is refused and `DEVVM_SETUP_DEV_PARTS` is not used: there
`setup-dev` runs the site's enrolment.

To skip the login in every new VM, let `setup-dev` pass a token. Create one on the host
with `claude setup-token` (it needs a Claude subscription and is valid for a long time),
save it in a file only you can read, and name that file in `~/.config/devvm/site.env`:

```
claude setup-token                        # prints the token
(umask 077; cat > ~/.config/devvm/claude-token)   # paste it, then Ctrl-D
echo "DEVVM_CLAUDE_TOKEN_FILE=$HOME/.config/devvm/claude-token" >> ~/.config/devvm/site.env
```

`setup-dev` sends the token over SSH's stdin, stores it in the VM as
`~/.config/devvm/claude-oauth-token` and exports it as `CLAUDE_CODE_OAUTH_TOKEN` from
`~/.bashrc`. Everything that runs as the VM user, including Claude itself and what it
starts, can read the token and use your Claude account with it, also while the VM
holds it in snapshots; it cannot use your host's SSH keys or upstream repositories. Use
a token of its own for devvm, so that you can revoke it separately. Your own login on
the host is not copied: host and VM would then share one session.

The VM user may use Docker and `sudo` without a password, so Claude can build and run
things freely inside the VM. Use `devvm reset dev` (or `devvm reset` for the clean
snapshot, without Claude Code) to return the VM to a known state if something goes
wrong; the shared worktree keeps its state, which git can restore.

Before it reverts, `reset` looks into the running VM at every git repository directly in
the VM user's home folder (and their linked worktrees). It lists changed or untracked
files and commits that no remote-tracking ref contains (as the VM last saw its remotes;
devvm does not fetch there), and asks. A repository without a remote, such as the
checkout that `push` fills, is compared with the host repository: branches the host does
not have are listed as "not fetched to the host" (`devvm fetch` brings them), and outside
a host repository as "cannot be compared". If the VM is shut off, saved or paused, or
git fails in a repository, `reset` says so and asks as well. Nothing found: no question.
Names from the VM are shown as printable ASCII, every other character (an umlaut, say) as
`?`, runs of spaces squeezed and each line cut at 200 characters. The VM has 30 seconds
and 64 KiB to answer; if it does not, that is "cannot look" and `reset` asks. Without a terminal the question fails, so scripts say `devvm reset -y`. A detached
HEAD with commits on no branch ("detached HEAD: N commits on no branch") and stashes
("N stashes") are listed as well. Not looked at: files outside any repository, and the
shared checkout, which is the host's. So if no repository has unpushed work, such files
are lost without a question; when the list is not empty, the question says that
everything else changed in the VM since the snapshot is lost as well.
