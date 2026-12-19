# Everforest development shell

Use Zsh on macOS or Linux with [Nix](https://nixos.org/download/) installed.
After installing Nix, restart the terminal. Clone the dev-setup branch of your fork
and run `./dev/apply` from the repository root. The build reads your username,
home directory and system at runtime. The root flake.lock pins nixpkgs.
Home Manager stops on conflicting unmanaged files. Review those before moving them.

Edit dev/aliases.zsh for shortcuts, dev/prompt.nix for Starship and dev/home.nix
for packages and LazyGit. The prompt uses Everforest Dark colors in true-color
terminals. Bat uses your terminal's ANSI palette. Use `command cat` for plain cat.
The terminal background and font remain under your terminal app's control.

Run `./dev/apply` after editing and open a new shell. Stage new files before
building because Nix reads Git-tracked paths. Commit and push your changes.
On other machines run `git pull --ff-only && ./dev/apply` from this checkout.
Keep secrets and machine-specific settings out of this public fork.

To disconnect the prompt and shortcuts, remove the dev-shell/init.zsh line
from .zshrc and start a new shell. The initial setup backs up an existing
.zshrc next to it. Use `home-manager generations` to find previous configurations
and run the desired generation's activate script to roll back.

## Interactive Zsh

Press Tab to filter completions with directory, file or Git branch previews.
Ctrl-R searches history, Ctrl-T inserts paths and Right accepts a suggestion.
Smart `cd` learns visited directories. Run `cdi` to pick one interactively
or `builtin cd` for normal Zsh navigation. Edit dev/completion.zsh for key
bindings and colors.

The aliases `ls`, `grep` and `diff` use eza, ripgrep and delta respectively.
Use `command ls`, `command grep` or `command diff` for traditional flags.
Without a file argument, ripgrep searches the current tree and normally
skips hidden and ignored files. Delta accepts two filenames or piped diffs.
