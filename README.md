# Rust Sandbox with Pi Agent

A Podman-based Rust development sandbox with the Pi AI coding agent pre-installed.

## Quick Start

```bash
# Build the image
podman build -t vibe-sandbox .

# Enter the sandbox (launches pi agent)
podman run -it --rm -v $(pwd):/workspace:Z -w /workspace vibe-sandbox pi

# Or drop into bash
podman run -it --rm -v $(pwd):/workspace:Z -w /workspace vibe-sandbox /bin/bash
```

## What's Included

- **Base:** Debian Bookworm (slim)
- **Rust:** Nightly via rustup
- **Pi Agent:** v0.1.9 (AI coding assistant)
- **Tools:** rustfmt, clippy

## Terminal Shortcuts

See [CHEATSHEET.md](./CHEATSHEET.md) for aliases like `sandbox-enter`, `sandbox-pi`, etc.

## Volume Mount

The `sb/` directory is mounted at `/workspace` inside the container. All your work persists locally.

## Pi Agent

Pi is a high-performance AI coding agent CLI. Once inside the sandbox:
- `pi` - Launch interactive mode
- `pi --help` - See available options
- `pi --version` - Check version


## Setup a project: 
The philosophy behind this project is such that a user may consult what an agent has done via git diff vibe/project - ie , an origin target 
Agents need a working copy within the project directory, the host needs to use this config on their git : 
git config receive.denyCurrentBranch updateInstead
Then set the remote "sandbox" to checkout do your prs 





