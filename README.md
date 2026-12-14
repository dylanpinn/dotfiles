# .dotfiles

My dotfiles, managed with `make`.

## Setup

On a new machine, create a `.mise.local.toml` file (ignored by git) with the
environment variables the `Makefile` needs. `mise` (`brew install mise`) reads
this file and exports the values into the shell.

```toml
[env]
EMAIL = "you@example.com"
NAME = "Your Name"
PROFILE = "personal" # or "work"
SIGNING_KEY = "ssh-ed25519 ..."
SSH_SIGN_PROGRAM = "/Applications/1Password.app/Contents/MacOS/op-ssh-sign" # optional
```

`PROFILE` selects the Brewfile used by `install-brew`,
`homebrew/<profile>.Brewfile`.

`SSH_SIGN_PROGRAM` is optional and defaults to 1Password's `op-ssh-sign`; set it
if your SSH signing program lives elsewhere.

Then install the configuration:

```bash
make
```

## Targets

- `make` / `make install` — install the configuration.
- `make install-<component>` — install a single component, such as
  `make install-nvim`, `make install-git`, or `make install-brew`.
- `make check` — check formatting for Lua and Prettier-managed files.
- `make lint` — lint Bash, Lua, shell, and Vim files.
- `make format` — format all supported files.
- `make dump-brew` — dump installed Homebrew packages into the profile's
  Brewfile.
