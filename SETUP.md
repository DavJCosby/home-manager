# Set up a new Mac or Linux machine

## 1. Clone the fork

If you already cloned the repo, skip to step 2.

```sh
git clone --branch dev-setup https://github.com/DavJCosby/home-manager.git
```

## 2. Check the prerequisites

Run `zsh --version` and `nix --version`. If either is missing, install
Zsh with your system package manager or follow the [Nix installer instructions](https://nixos.org/download/)
for your OS. Reopen your terminal after installing Nix.

## 3. Activate the profile

From the root of the cloned repository, run these commands in order.

```sh
git switch dev-setup
./dev/apply
exec zsh
```

The script installs Home Manager and the shared tools. It backs up an existing
`.zshrc` before adding the line that loads the profile. If activation reports
a conflicting file, review it and move it aside before retrying `./dev/apply`.

Run `alias lg` to verify that Zsh loaded the profile. It should print
`lg=lazygit`. If new terminals open in Bash, set Zsh as your default shell.

## Sync later

From the repository root, run `git pull --ff-only && ./dev/apply && exec zsh`.
See the [shell guide](dev/README.md) for shortcuts and customization.
