# Lab dotfiles

Shared shell and npm configuration for the Northbridge Accessibility Lab test
machines.

These are the configs we use on the VoiceOver smoke-test runners and the small
CI box that publishes our internal diagnostics packages. Nothing exciting, but
new lab machines start acting like the old ones after one clone.

## What's here

- `.zshrc` — prompt, history settings, and the handful of aliases we actually
  use during a11y test passes
- `.npmrc` — scope mapping so `@nsu-a11y-lab/*` packages resolve from GitHub
  Packages (token is read from the environment, never committed)
- `.gitconfig` — conservative defaults so nobody commits a half-finished
  rebase by accident

## Using them

```sh
git clone https://github.com/nsu-a11y-lab/dotfiles.git ~/.dotfiles
ln -s ~/.dotfiles/.zshrc ~/.zshrc
ln -s ~/.dotfiles/.gitconfig ~/.gitconfig
```

The `.npmrc` expects `GITHUB_TOKEN` in your environment. Ask in the lab
channel for the read token if you're installing `@nsu-a11y-lab/a11y-diagnostics`
on a new machine.
