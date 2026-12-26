# Homebrew tap for Lore Hex

```bash
brew install lore-hex/tap/allrouter      # https://github.com/Lore-Hex/AllRouter
brew install lore-hex/tap/burstyrouter   # https://github.com/Lore-Hex/BurstyRouter
```

Use the full names. Homebrew then trusts just that formula and no other from this tap.

`update.py` writes the formulas from the newest releases. It takes a file only if GitHub's attestation says that the project's own release workflow built it from that release's tag. A workflow runs it every six hours, installs the result on macOS and Linux, and commits it if everything passes. To do it at once, start the workflow by hand.
