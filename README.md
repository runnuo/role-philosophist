# runnuo/role-philosophist

Standalone [Nuo Role Plugin](https://github.com/runnuo/nuo-server) for workspace-free philosophical inquiry and reflection.

## Capabilities

- **Workspace posture**: Unbound (`workspace_bound = false`) — shares one cross-directory bench regardless of your working directory.
- **Built-in tools**: `read_url`, `search_web`, `recall_memory` (no filesystem mutation or command execution).
- **Admission**: Pure-prompt plugin with `confined = true`; activates immediately with no approval step required.

## Install

```bash
./install.sh
```

Installs `role.toml` and `prompt.md` into `${XDG_CONFIG_HOME:-$HOME/.config}/nuo/roles/philosophist/`.

## Usage

```bash
nuo --role philosophist
```

Or inside an active Nuo session:

```text
/role philosophist
/role philosophist --new
```
