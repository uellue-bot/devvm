## Upgrading from the version in the data management system repository

devvm started in the data management system ("modama") repository. Since then:

- All settings are named `DEVVM_<old name>`, e.g. `DEVVM_RAM_MB`, in the files as in
  the environment, and so are the variables available to project commands
  (`DEVVM_VM_NAME`, `DEVVM_VM_REPO`, ...). Rename them in `.devvm/config.env` and
  `.devvm/commands.sh`.
- The site settings are in `~/.config/devvm/site.env` (formerly
  `~/.config/modama-devvm/site.env`); run `devvm setup` to create it, with the same
  pool directory and key as before. Existing VMs, their pool and host keys keep working.

New VMs share the checkout by default. VMs created before that share nothing and keep
working with `push` and `fetch`; set `DEVVM_SHARE_WORKSPACE=0` to create more of that
kind.

The command is `devvm` from this repository (installed with `install.sh`) instead of
`devvm/devvm.sh` in the project.

