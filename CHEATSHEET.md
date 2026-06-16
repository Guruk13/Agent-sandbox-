# Rust Sandbox - Terminal Shortcuts Cheatsheet (Podman)

## Quick Setup

Add these aliases to your shell config (`~/.bashrc`, `~/.zshrc`, or `~/.profile`):

```bash
# ============================================
# Rust Sandbox Shortcuts (Podman)
# ============================================

# Path to sandbox directory (adjust as needed), run it in the project's directory 
export SANDBOX_DIR="/path/to/your/vibespace"

# Build the sandbox container
alias sandbox-build="podman build -t rust-sandbox $SANDBOX_DIR"

# Enter the sandbox - launches pi agent
alias sandbox-enter="podman run -it --rm -v $SANDBOX_DIR:/workspace:Z -w /workspace rust-sandbox pi"

# Enter with bash shell instead of pi
alias sandbox-bash="podman run -it --rm -v $SANDBOX_DIR:/workspace:Z -w /workspace rust-sandbox /bin/bash"

# Run a single command in the sandbox
sandbox-run() {
    podman run --rm -v "$SANDBOX_DIR:/workspace:Z" -w /workspace rust-sandbox "$@"
}

# Run cargo commands in the sandbox
sandbox-cargo() {
    podman run --rm -v "$SANDBOX_DIR:/workspace:Z" -w /workspace rust-sandbox cargo "$@"
}

# Run pi with arguments
sandbox-pi() {
    podman run -it --rm -v "$SANDBOX_DIR:/workspace:Z" -w /workspace rust-sandbox pi "$@"
}
```

## Usage Examples

| Command | Description |
|---------|-------------|
| `sandbox-build` | Build the Docker image |
| `sandbox-enter` | Drop into pi agent |
| `sandbox-bash` | Drop into bash shell |
| `sandbox-run rustc --version` | Run any command |
| `sandbox-cargo build` | Run cargo commands |
| `sandbox-cargo test` | Run tests |
| `sandbox-pi --help` | Run pi with arguments |
| `sandbox-pi --version` | Check pi version |

## First Time Setup

```bash
# 1. Source your updated shell config
source ~/.bashrc  # or ~/.zshrc

# 2. Build the sandbox image
sandbox-build

# 3. Enter the sandbox (launches pi)
sandbox-enter

# 4. Or verify Rust/pi are installed
sandbox-run rustc --version
sandbox-run pi --version
```

## One-liner Installation

Copy-paste this to append shortcuts to your `.bashrc`:

```bash
cat >> ~/.bashrc << 'EOF'

# Rust Sandbox Shortcuts (Podman)
export SANDBOX_DIR="trusting/vibe/output/is/bad"
alias sandbox-build="podman build -t rust-sandbox $SANDBOX_DIR"
alias sandbox-enter="podman run -it --rm -v $SANDBOX_DIR:/workspace:Z -w /workspace rust-sandbox pi"
alias sandbox-bash="podman run -it --rm -v $SANDBOX_DIR:/workspace:Z -w /workspace rust-sandbox /bin/bash"
sandbox-run() { podman run --rm -v "$SANDBOX_DIR:/workspace:Z" -w /workspace rust-sandbox "$@"; }
sandbox-cargo() { podman run --rm -v "$SANDBOX_DIR:/workspace:Z" -w /workspace rust-sandbox cargo "$@"; }
sandbox-pi() { podman run -it --rm -v "$SANDBOX_DIR:/workspace:Z" -w /workspace rust-sandbox pi "$@"; }
EOF
source ~/.bashrc
```

## Notes

- The `sb/` directory is mounted as `/workspace` inside the container
- Files created in the container persist in `sb/`
- The container runs as a non-root `sandbox` user (UID 1000)
- **Pi Agent v0.1.9** is pre-installed and available as `pi`
- Uses Rust **nightly** toolchain (required by pi_agent_rust)
- Includes: `rustfmt`, `clippy`
- The `:Z` suffix on volume mounts handles SELinux relabeling (safe to use even without SELinux)

## Podman vs Docker

This setup uses **Podman** (rootless, daemonless). Key differences:
- No daemon required
- Runs as your user (no sudo)
- Drop-in replacement for most Docker commands
- If you must use Docker, replace `podman` with `docker` in all commands
