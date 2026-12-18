## Copying files

`devvm cp` copies one file or folder out of a VM or into it, as `docker cp` does, over
the same verified SSH connection as every other command:

```
devvm cp :report.md ./report.md        # out of this checkout's VM, from ~/report.md there
devvm cp ./paper.pdf :docs             # into the VM: ~/docs/paper.pdf, if docs is a folder
devvm cp :results/. ./results          # the folder's contents, merged into ./results
devvm cp myproject-main:/tmp/log .     # another VM, by name (the same as -n NAME)
```

The rules are docker's: a file to a path that does not exist is written under that
name, onto a file replaces it, into a folder lands in it under its own name; a folder
to a path that does not exist is created there, into a folder lands in it under its own
name, and `FOLDER/.` copies its contents. A destination ending in `/` must be a folder,
unless a folder is copied. Parent folders are not created. Folders go with everything in
them, modes are kept (except setuid and setgid bits, and under the umask of the side
that receives the copy; out of a VM, a folder that exists already keeps its own mode),
and a link is copied as a link. A local path that contains a colon
is written with `./` or as an absolute path.

`cp` takes no options: there is no `-r` or `-a`, because folders are always copied with
everything in them, as they are; a local path that starts with `-` is written `./-x`.
Copying from one VM to another is not offered: copy out to the workstation, then in. On
the VM's side no shell expands the path: `~` and wildcards are taken as they are, so
type `:docs` for `~/docs`, and copy a folder, or `FOLDER/.`, instead of `*.md`.

What differs from `docker cp`:

| docker cp | devvm cp |
|---|---|
| `CONTAINER:PATH` | `VM:PATH`, or `:PATH` for the VM devvm acts on (this checkout's, or `-n`'s) |
| a path in the container is relative to `/` | a relative path in the VM is relative to the VM user's home folder (not to the workspace, where `devvm ssh` starts) |
| the container may be stopped | the VM must be running; one that is off, saved or paused is refused |
| copies out of the container belong to you, into it to root | out of the VM to you, into it to the VM user |
| `-a`, `-L`, `-q`, `-` (a tar stream) | not offered; for a stream: `devvm ssh 'tar -C DIR -cf - .' > x.tar` |
| a link in the destination: follows it if it is the destination itself, refuses to put a folder in its place, replaces it by a file | into a VM, as docker: the VM's links are followed or replaced; out of a VM: stops at each of them, see below |

A relative path in the VM starts at the VM user's home folder, not at the workspace:
after `devvm ssh 'cd out && ls'`, the same folder is `:out`, and a file in the workspace
is `:/workspaces/<folder name>/file`.

Into a VM, a link already at the destination is the VM's own and is treated as docker
treats it: a destination that is a link to a folder is followed (`devvm cp ./a.txt :d`
writes into the folder `d` leads to), a file takes the place of a link of the same name
(the link is replaced, not written through), and a folder that would take the place of a
link stops `cp` with cp's message. A file in the destination that is read-only or a hard
link is replaced as well, not written into.

Links whose target lies outside are treated as docker treats them, in both directions: a
relative link that leads out of the folder the copy goes into (`../../elsewhere`, also
as the copied entry itself) stops `cp`, which names it and writes nothing; an absolute
link (`/etc/passwd`), and a relative one that leads out of the copied folder but stays in
the folder it goes into, is copied as a link, never followed, and `cp` names it in its
output. Such a link can replace a file of yours of the same name.

Out of a VM, what arrives is written by the VM, so `cp` is careful with it. It unpacks
the copy into a new empty folder (`.devvm-cp.XXXXXX`, next to what it writes, removed
afterwards) as you, never as root, and checks it before anything is written to the
destination. It stops, names the entry and writes nothing if the VM sent something other
than what was asked for, if something in it is not a file, a folder or a link (a FIFO,
a device), if something in it cannot be read (its mode lacks `r`, or `x` for a folder),
if a file meets a folder of the same name in the destination or the other way round, or
if a place it would write to is a link that already lies in the destination: an earlier copy out of the VM can have left a link such as
`./x/d -> ../elsewhere`, and the next `devvm cp :out/. ./x` would otherwise write
through it. A link from the VM replaces a link of the same name and is not followed. A
destination that is itself a link stops `cp` too, however it is typed (`x/d`, `x/d/`,
`x/d/.`); type the folder it leads to if you mean that one. The parts of the destination
before its last are yours and are followed, links included: with `x/d` a link,
`devvm cp :out/. x/d/sub` writes where `x/d` leads, also when an earlier copy out of the
VM left that link. So look at a folder an earlier copy filled before you type a path
through it. Names from the VM are printed with printable ASCII only.

Try it: `devvm ssh 'mkdir ~/out && ln -s ../elsewhere ~/out/d'`, then
`devvm cp :out ./x` copies the link. Then
`devvm ssh 'rm ~/out/d && mkdir ~/out/d && touch ~/out/d/f'`, and `devvm cp :out/. ./x`
stops and names `./x/d`.

What `cp` does not check: what the copied files are. A copy out of a VM is data the VM
wrote; mind where you put it and what opens or runs it there (a script, a git hook in
`.git/`, a `.devvm/` folder). Do not copy out of a VM into a folder that VM shares
(`DEVVM_MOUNTS`, the shared checkout): the VM can change it between the check and the
copy. `cp` sets no limit on size or time: only the free space of the disk bounds a copy,
and a VM can send as much as that disk takes, twice for a while (the new folder and the
destination). A file from a VM can also claim any size: a stream of 10 KB can leave a
sparse file of 1 TB apparent size, which takes little space until something reads or
copies it in full.

